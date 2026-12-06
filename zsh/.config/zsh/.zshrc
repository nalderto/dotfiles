# ====================
# PLUGINS
# ====================

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Powerlevel10k Prompt
source $ZDOTDIR/plugins/p10k/powerlevel10k.zsh-theme
# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh

# Autosuggestions
source $ZDOTDIR/plugins/autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HISTORY_IGNORE="(cd *|vim *|nvim *|vi *|git add*|git commit -m*)"
bindkey '^h' autosuggest-toggle

# lf Integration
ZSH_SELECT_WITH_LF_DIR_BIND="^O"
ZSH_SELECT_WITH_LF_FILE_BIND="^F"
source $ZDOTDIR/plugins/lf/zsh-select-with-lf.plugin.zsh

# Autocomplete
source $ZDOTDIR/plugins/autocomplete/zsh-autocomplete.plugin.zsh

# Syntax Highlighting
source $ZDOTDIR/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh


# ====================
# STARTUP SCRIPTS
# ====================
# Aliases
source $ZDOTDIR/aliases.zsh

# Machine-Specific Customizations
if [[ -f $ZDOTDIR/custom.zsh ]]; then
  source $ZDOTDIR/custom.zsh
fi


# ====================
# FILE NAVIGATION
# ====================
# Tab complete hidden files
setopt globdots

# Auto cd
setopt auto_cd

# ====================
# STYLE
# ====================
# Style Autocomplete
zstyle ':completion:*:messages' format ' %F{purple} -- %d --%f'
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
# Highlight on tab
zstyle ':completion:*' menu select


# ====================
# HISTORY
# ====================
# Enable fuzzy matching (substrings, typos, and partial words anywhere in the command/path)
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'l:|=* r:|[._-]=* r:|=*'

# Show 16 visible rows at a time
zstyle ':autocomplete:*' list-lines 16

# Show completions immediately as you type (without waiting for Tab)
zstyle ':autocomplete:*' min-input 1
zstyle ':autocomplete:*' delay 0.05

# Prevent duplicates in history
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS


# ====================
# KEYBINDS
# ====================
# Force Emacs keybindings (disable vi mode) before custom bindkeys
bindkey -e

# Make Tab go straight to the menu and cycle there
bindkey '\t' menu-select "$terminfo[kcbt]" menu-select
bindkey -M menuselect '\t' menu-complete "$terminfo[kcbt]" reverse-menu-complete

# Text Navigation
## Allow Backspace to Previous Line
bindkey '^?' backward-delete-char

## Home Key Goes to Beginning of Line
bindkey "^[[H" beginning-of-line # xterm
bindkey "^[[1~" beginning-of-line # tmux

## End Key Goes to End of Line
bindkey "^[[F" end-of-line # xterm
bindkey "^[[4~" end-of-line # tmux

## Delete Key Delete Character in Front of Cursor
bindkey "^[[3~" delete-char

## Use Ctrl + Arrow Key to Jump Forward/Backward by Word
if [[ $(uname) == "Darwin" ]]; then
  # macOS uses alt or cmd
  bindkey "^[[1;3C" forward-word
  bindkey "^[[1;3D" backward-word
else
  # Linux uses ctrl
  bindkey "^[[1;5C" forward-word
  bindkey "^[[1;5D" backward-word
fi
