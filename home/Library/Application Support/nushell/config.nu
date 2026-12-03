use rex-project.nu

$env.config.show_banner = false
$env.config.edit_mode = 'vi'
$env.config.cursor_shape.vi_insert = 'line'
$env.config.cursor_shape.vi_normal = 'block'

$env.config.keybindings ++= [{
    name: open_neovim
    modifier: control
    keycode: char_e
    mode: [emacs, vi_normal, vi_insert]
    event: { send: executehostcommand, cmd: 'nvim' }
}, {
    name: complete_history_hint
    modifier: control
    keycode: char_f
    mode: [emacs, vi_normal, vi_insert]
    event: {
        until: [
            { send: historyhintcomplete }
            { send: menuright }
            { send: right }
        ]
    }
}]

if not (which direnv | is-empty) {
    $env.config.hooks.pre_prompt ++= [{||
        let exported = (^direnv export json | complete)
        if not ($exported.stderr | is-empty) { print --stderr --no-newline $exported.stderr }
        if $exported.exit_code != 0 { return }

        let changes = ($exported.stdout | from json | default {})
        load-env $changes
        # direnv emits PATH in the external, colon-separated form.
        if 'PATH' in $changes {
            $env.PATH = ($env.PATH | split row (char esep))
        }
    }]
}

if not (which carapace | is-empty) {
    $env.config.completions.external.enable = true
    $env.config.completions.external.completer = {|spans|
        try {
            let matches = (^carapace $spans.0 nushell ...$spans | from json)
            if not ($matches | is-empty) { $matches }
        } catch { null }
    }
}
