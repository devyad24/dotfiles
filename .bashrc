#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

parse_git_branch() {
  git branch 2>/dev/null | grep \* | sed 's/* \(.*\)/ (\1)/'
}

alias ls='ls --color=auto'
alias grep='grep --color=auto'
#PS1='[\u@\h \W]\$ '
PS1="\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\[\e[1;33m\]$(parse_git_branch)\[\e[0m\] \$ "
export PATH=$PATH:/home/dev/.cargo/bin
if command -v pyenv 1>/dev/null 2>&1; then
    eval "$(pyenv init - bash)"
fi

export PATH="/home/dev/.duckdb/cli/latest":$PATH

if ! pgrep -u "$USER" ssh-agent > /dev/null; then
    ssh-agent -t 1h > "$XDG_RUNTIME_DIR/ssh-agent.env"
fi
if [ ! -S "$SSH_AUTH_SOCK" ]; then
    source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
fi

# add Pulumi to the PATH
export PATH=$PATH:/home/dev/.pulumi/bin
source /usr/share/nvm/init-nvm.sh

alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
export PATH=$PATH:/home/dev/go/bin/hello

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac


source ~/my-environment.sh
