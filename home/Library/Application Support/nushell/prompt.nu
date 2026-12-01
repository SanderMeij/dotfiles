const palette = {
    blue: '#92A2D5'
    green: '#90B99F'
    yellow: '#E6B99D'
    orange: '#F5A191'
    red: '#EA83A5'
    gray1: '#1B1B1C'
    gray2: '#2A2A2C'
    white: '#C9C7CD'
}

def left-bubble [text: string, color: string, icon: string] {
    [
        $"(ansi {fg: $color, bg: $palette.gray1})"
        $"(ansi {fg: $palette.gray1, bg: $color})($icon) "
        $"(ansi {fg: $color, bg: $palette.gray2}) "
        $"(ansi {fg: $palette.white, bg: $palette.gray2, attr: b})($text) "
        $"(ansi {fg: $palette.gray2, bg: $palette.gray1})(ansi reset)"
    ] | str join
}

def right-bubble [text: string, color: string, icon: string] {
    [
        $"(ansi {fg: $palette.gray2, bg: $palette.gray1})"
        $"(ansi {fg: $palette.white, bg: $palette.gray2}) ($text) "
        $"(ansi {fg: $color, bg: $palette.gray2})"
        $"(ansi {fg: $palette.gray2, bg: $color}) ($icon) "
        $"(ansi {fg: $color, bg: $palette.gray1})(ansi reset)"
    ] | str join
}

export def left [] {
    let failed = ($env.LAST_EXIT_CODE? | default 0) != 0
    let cwd = ($env.PWD | path expand)
    let home = ($nu.home-dir | path expand)
    let dir = if $cwd == $home {
        '~>'
    } else if ($cwd | str starts-with $"($home)/") {
        $"~>/($cwd | path relative-to $home)"
    } else {
        $env.PWD
    }

    if $failed {
        left-bubble $dir $palette.red ''
    } else if ('.git' | path exists) {
        left-bubble $dir $palette.blue ''
    } else {
        left-bubble $dir $palette.blue ''
    }
}

export def right [] {
    # Use Git's stable porcelain output instead of requiring the gstat plugin.
    let status = (^git --no-optional-locks status --porcelain=v2 --branch | complete)
    if $status.exit_code != 0 { return '' }

    let lines = ($status.stdout | lines)
    let branch = ($lines | parse '# branch.head {name}' | get 0.name? | default '')
    let changes = ($lines | parse --regex '^[12u] (?P<staged>\S)(?P<modified>\S) ')
    let untracked = ($lines | where {|line| $line | str starts-with '? ' } | length)
    let modified = ($changes | where modified != '.' | length) + $untracked
    let staged = ($changes | where staged != '.' | length)
    let divergence = ($lines | parse --regex '^# branch\.ab \+(?P<ahead>\d+) -(?P<behind>\d+)$' | get 0?)

    [
        (if $modified > 0 { right-bubble ($modified | into string) $palette.green '' })
        (if $staged > 0 { right-bubble ($staged | into string) $palette.yellow '' })
        (if $divergence != null and ($divergence.ahead != '0' or $divergence.behind != '0') {
            right-bubble $"($divergence.ahead) | ($divergence.behind)" $palette.orange ''
        })
        (right-bubble $branch $palette.blue '')
    ] | compact | str join ' '
}
