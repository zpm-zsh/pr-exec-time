#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin helpers
fpath+=( "$PLUGINS_DIR/zpm-zsh---pretty-time-zsh/functions" )
load_plugin pretty-time-zsh
load_plugin pr-exec-time

_pr_exec_time_preexec
run_hooks
assert_eq '' "$pr_exec_time" 'hidden for a command faster than the default threshold'

PR_EXEC_TIME_ELAPSED=0
_pr_exec_time_preexec
run_hooks
assert_match '[0-9]' "$(plain "$pr_exec_time")" 'shown when PR_EXEC_TIME_ELAPSED set after load is reached'

PR_EXEC_TIME_ELAPSED=5
_pr_exec_time_timer=$(( SECONDS - 7 ))
run_hooks
assert_eq ' 7s' "$(plain "$pr_exec_time")" 'seconds form for a command that ran 7 seconds'

_pr_exec_time_timer=$(( SECONDS - 125 ))
run_hooks
assert_eq ' 2m 5s' "$(plain "$pr_exec_time")" 'minutes form for a command that ran 125 seconds'

_pr_exec_time_timer=$(( SECONDS - 3 ))
run_hooks
assert_eq '' "$pr_exec_time" 'hidden below PR_EXEC_TIME_ELAPSED'

harness_finish
