# --- options ---
HISTFILE=~/.zsh_history
HISTSIZE=10000000
SAVEHIST=10000000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
setopt auto_cd auto_pushd pushd_ignore_dups pushd_minus
setopt always_to_end complete_in_word interactive_comments long_list_jobs
unsetopt flow_control menu_complete
WORDCHARS=''
export PAGER="${PAGER:-less}" LESS="${LESS:--R}"

# --- completion ---
fpath+=(/opt/homebrew/share/zsh/site-functions)
autoload -Uz compinit && compinit -d ~/.zcompdump
autoload -Uz bashcompinit && bashcompinit
zmodload zsh/complist
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path ~/.cache/zsh
zstyle ':completion:*:cd:*' tag-order local-directories directory-stack path-directories
zstyle ':completion:*:*:*:*:processes' command "ps -u $USERNAME -o pid,user,comm -w -w"
complete -o nospace -C "$(command -v terraform)" terraform
complete -o nospace -C "$(command -v tofu)" tofu

# --- key bindings ---
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search edit-command-line
autoload -Uz bracketed-paste-magic url-quote-magic
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line
zle -N bracketed-paste bracketed-paste-magic
zle -N self-insert url-quote-magic
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line '^[OH' beginning-of-line '^[[1~' beginning-of-line
bindkey '^[[F' end-of-line       '^[OF' end-of-line       '^[[4~' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word '^[[1;5D' backward-word
bindkey '^[[Z' reverse-menu-complete
bindkey '^X^E' edit-command-line
bindkey ' ' magic-space

# show dots while waiting for completion (COMPLETION_WAITING_DOTS)
expand-or-complete-with-dots() {
  print -Pn '%F{red}…%f'
  zle expand-or-complete
  zle redisplay
}
zle -N expand-or-complete-with-dots
bindkey '^I' expand-or-complete-with-dots

# esc esc: toggle sudo prefix (sudo plugin)
sudo-command-line() {
  [[ -z $BUFFER ]] && zle up-history
  if [[ $BUFFER == sudo\ * ]]; then BUFFER="${BUFFER#sudo }"; else BUFFER="sudo $BUFFER"; fi
  CURSOR=$#BUFFER
}
zle -N sudo-command-line
bindkey '\e\e' sudo-command-line

# --- terminal title ---
autoload -Uz add-zsh-hook
title-precmd()  { print -Pn '\e]0;%n@%m:%~\a' }
title-preexec() { print -rn -- $'\e]0;'"${(V)1[1,80]}"$'\a' }
add-zsh-hook precmd title-precmd
add-zsh-hook preexec title-preexec

# completion for asp (see .functions)
compdef _asp asp

# starship prompt
if [ -x "$(command -v starship)" ]; then
  eval "$(starship init zsh)"
fi

# use gnu dircolors
if [ -x "$(command -v gdircolors)" ]; then alias dircolors='gdircolors'; fi
eval `dircolors --sh ~/.gruvbox.dircolors`

# enable ls colors for zsh completion
if [ -x "$(command -v gls)" ]; then
  alias ls='gls --color=auto'
elif ls --color=auto -d . &>/dev/null; then
  alias ls='ls --color=auto'
fi
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# osx md5sum fallback
if [ ! -x `whence -p md5sum` ]; then alias md5sum='md5 -r'; fi

# create vim swap and undodir if they do not exist
[ ! -d ~/.vim/swap ] && mkdir ~/.vim/swap
[ ! -d ~/.vim/undodir ] && mkdir ~/.vim/undodir

# disable python virtualenv prompt
# export VIRTUAL_ENV_DISABLE_PROMPT=1

# allow GPG to send passsword prompts
export GPG_TTY=$(tty)

# homebrew
export HOMEBREW_NO_ANALYTICS=1

# kubectl aliases
#for kube_aliases in ~/.kube/aliases-*; do source "${kube_aliases}"; done
for kube_aliases in ~/.kube/aliases-*(N); do source "${kube_aliases}"; done

# show pmatrix on new tmux shells
if [[ -n "$TMUX" && -n "$MATRIX_ENABLED" ]]; then
  pmatrix -s -T "${SHELL:t}"; tput reset
fi

# syntax highlighting (must be loaded last)
source ~/.zsh-custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
