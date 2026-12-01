use std/util 'path add'
use prompt.nu

path add /opt/local/sbin /opt/local/bin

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
