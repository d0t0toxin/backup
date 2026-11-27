# normal terminal behavior
bindkey '^[[1;5C' forward-word          # Ctrl+Right
bindkey '^[[1;5D' backward-word         # Ctrl+Left
bindkey '^[[3;5~' kill-word             # Ctrl+Delete
bindkey '^H' backward-kill-word         # Ctrl+Backspace (works in many terminals)

## custom prompt
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '%b '
setopt PROMPT_SUBST
PROMPT='%F{green}%D{%-H:%M:%S}%f %F{blue}%~%f %F{red}${vcs_info_msg_0_}%f$ '

## history
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY          # share history between terminals
setopt HIST_IGNORE_ALL_DUPS   # no duplicate entries
setopt HIST_IGNORE_SPACE      # commands starting with a space aren't saved
setopt APPEND_HISTORY

## shell behavior
setopt AUTO_CD                # type a directory name to cd into it
setopt CORRECT                # suggest fixes for typos
setopt INTERACTIVE_COMMENTS   # allow # comments in the terminal
setopt NO_BEEP
unsetopt correct # disable the autocorrect

## aliases
alias x='exit'
alias vi='nvim'
alias vim='sudo -E nvim'

## env variables
export TERM=xterm-256color
export PATH="$HOME/.local/bin:$PATH"
export PATH="/home/d0t0/go/bin:$PATH"


