set -U fish_user_paths (brew --prefix llvm)/bin $fish_user_paths
set -U fish_user_paths ~/go/bin $fish_user_paths
set fish_greeting

## Customizing the prompt
function fish_prompt
    # string join '' -- $(set_color AAAAAA) [$USER] ' ' $(set_color brblue) $(prompt_pwd) (fish_git_prompt) $(set_color white) '>'
     # string join '' -- $(fish_git_prompt) '>'
     # printf '[%s] %s %s>' $USER (prompt_pwd) (fish_git_prompt '[%s]')

     set -l last_status $status
     set -l stat

     if test $last_status -ne 0
        set stat " \$$last_status"
     end

     string join '' --                                  \
         (set_color AAAAAA) [$USER] ' '                 \
         (set_color brblue) (prompt_pwd)                \
         (set_color 7777EE) (fish_git_prompt ' [%s]')   \
         (set_color EE6666) $stat\
         (set_color white) '>'
end

## A simple command that copies the current working directory to the clipboard
function cpwd
    if test "$(uname)" = "Darwin"
        pwd | tr -d '\n' | pbcopy
    else
        echo Feature not implemented on this platform
    end
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

