use std/util 'path add'
use prompt.nu

path add /opt/local/sbin /opt/local/bin
path add ($nu.home-dir | path join .local bin)

# The managed Pi launcher supplies its own Node runtime when executed.
let pi_bin = ($nu.home-dir | path join .pi agent bin)
if ($pi_bin | path exists) { path add $pi_bin }

if not (which fnm | is-empty) {
    let fnm_env = (^fnm env --json | from json)
    load-env $fnm_env
    path add ($fnm_env.FNM_MULTISHELL_PATH | path join bin)
}

$env.PROMPT_COMMAND = {|| prompt left }
$env.PROMPT_COMMAND_RIGHT = {|| prompt right }
$env.PROMPT_INDICATOR = {|| ' ' }
$env.PROMPT_INDICATOR_VI_INSERT = {|| ' ' }
$env.PROMPT_INDICATOR_VI_NORMAL = {|| ' ' }
$env.PROMPT_MULTILINE_INDICATOR = {|| ' ' }

$env.TRANSIENT_PROMPT_COMMAND = {|| '' }
$env.TRANSIENT_PROMPT_COMMAND_RIGHT = {|| '' }
$env.TRANSIENT_PROMPT_INDICATOR = {|| '' }
$env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = {|| '' }
$env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = {|| '' }
$env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = {|| '' }
