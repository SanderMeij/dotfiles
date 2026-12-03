def pick [items: list<string>, prompt: string, height: string] {
    let result = ($items | str join (char nul) | ^fzf --read0 --print0 --no-sort --reverse --height $height --prompt $prompt | complete)
    if $result.exit_code in [1 130] { return null }
    if $result.exit_code != 0 { error make { msg: ($result.stderr | str trim) } }
    $result.stdout | split row (char nul) | first
}

def project-paths [root: path] {
    let root = ($root | path expand)
    let projects = if ($root | path exists) {
        # BSD find: recognize Git worktrees (.git files) as well as Git and JJ directories.
        ^/usr/bin/find $root -maxdepth 6 '(' -name .git -o -name .jj ')' -prune -print0 -o -type d '(' -name '.*' -o -name node_modules -o -name target -o -name vendor ')' -prune
        | split row (char nul)
        | where {|marker| $marker != '' }
        | each {|marker| $marker | path dirname }
    } else { [] }
    let dotfiles = ($nu.home-dir | path join dotfiles)
    let extra = if (($dotfiles | path join .git) | path exists) or (($dotfiles | path join .jj) | path exists) { [$dotfiles] } else { [] }
    $projects | append $extra | uniq | sort
}

def project-label [path: string] {
    if ($path | str starts-with $"($nu.home-dir)/") {
        $"~/($path | path relative-to $nu.home-dir)"
    } else { $path }
}

def rankable [label: string] {
    # Rander's input protocol is newline-delimited, unlike the picker.
    not (($label | str contains (char nl)) or ($label | str contains (char cr)))
}

def rank-projects [labels: list<string>, active: list<string>] {
    let ranked = if (which rander | is-empty) { $labels } else {
        let candidates = ($labels | where {|label| rankable $label })
        let open = ($candidates | where {|label| $label in $active })
        let result = ($candidates | str join (char nl) | ^rander session get --active ...$open | complete)
        if $result.exit_code == 0 {
            # Rander also returns old entries from its DB. Only offer present projects.
            $result.stdout | lines | where {|label| $label in $labels } | append $labels | uniq
        } else { $labels }
    }
    $ranked | where {|label| $label in $active } | append ($ranked | where {|label| $label not-in $active })
}

def select-client [height: string] {
    if ($env.REX_CLIENT? | is-not-empty) { return $env.REX_CLIENT }
    let clients = (^rex client ls --json | from json | get clients | where {|c| $c.connection_state == 'connected' and $c.info?.kind? == 'app' })
    if ($clients | is-empty) { error make { msg: 'Open the Rex app before selecting a project.' } }
    if ($clients | length) == 1 { return $clients.0.client_id }
    let options = ($clients | each {|c| { title: $"($c.info.label? | default 'Rex')  ($c.client_id)", id: $c.client_id } })
    let selected = (pick ($options | get title) 'Rex client> ' $height)
    if $selected == null { return null }
    $options | where title == $selected | get 0.id
}

# Fuzzy-pick a local repository and open or reuse its Rex session.
export def main [--root: path = ~/development, --client: string, --height: string = '40%'] {
    let current_id = if ($env.REX_BLOCK? | is-not-empty) {
        ^rex whoami --json | from json | get session_id?
    } else { null }
    let sessions = (^rex ls --json | from json | get sessions)
    let current_labels = ($sessions | where {|s| $s.session_id == $current_id } | get label? | compact)
    let projects = (
        project-paths $root
        | each {|path| { label: (project-label $path), path: $path } }
        | where {|p| $p.label not-in $current_labels }
    )
    if ($projects | is-empty) { error make { msg: 'No other Git or Jujutsu projects found.' } }
    let existing = ($sessions | get label? | compact)
    let ordered = (rank-projects ($projects | get label) $existing)
    let selected = (pick $ordered 'Project> ' $height)
    if $selected == null { return }
    let project = ($projects | where label == $selected | first)
    if not ($project.path | path exists) { error make { msg: 'Selected project no longer exists.' } }

    let target = if $client != null { $client } else { select-client $height }
    if $target == null { return }

    let matches = (^rex ls --json | from json | get sessions | where label == $project.label)
    if ($matches | length) > 1 { error make { msg: $"Multiple Rex sessions named ($project.label). Rename one before switching." } }
    let id = if ($matches | is-not-empty) {
        $matches.0.session_id
    } else {
        ^rex new $project.label -c $project.path --window Terminal --shell=none --json -- $nu.current-exe | from json | get session_id
    }
    let switched = (^rex -C $target do session.select $"session_id=($id)" | complete)
    if $switched.exit_code != 0 { error make { msg: ($switched.stderr | str trim) } }
    if (rankable $project.label) and not (which rander | is-empty) {
        ^rander session add $project.label | complete | ignore
    }
}
