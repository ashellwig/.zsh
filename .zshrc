####################################################
# .zshrc                                          ##
# @ashellwig                                      ##
# Purpose: Set options for interactive shells     ##
####################################################

# --- Path ---
# $PATH
source "${ZDOTDIR}/.zshenv"
# source /etc/profile

# $FPATH
typeset -U fpath
fpath=(
  $fpath
  ${ZDOTDIR}/functions/zsh-completions/src
  ${ZDOTDIR}/site-functions/
  ${ZDOTDIR}/site-functions/functions/
  ${HOME}/.docker/completions
)
fpath=(≈ $fpath)

for func in $^fpath/*(N-.x:t); do autoload $func; done

# --- Functions ---
# Completion
. ${ZDOTDIR}/settings/completionsettings.zsh
# Drop-in Functions and Scripts
if [[ -d ${ZDOTDIR}/functions.d ]]; then
  for file in ${ZDOTDIR}/functions.d/*.zsh; do
    . "$file"
  done
fi
# Plugins
if [[ -d ${ZDOTDIR}/plugins ]]; then
  for file in ${ZDOTDIR}/plugins/*/*.plugin.zsh; do
    . "$file"
  done
fi

# --- Options / Settings ---
# Syntax Highlighting
. ${ZDOTDIR}/settings/syntaxhighlightsettings.zsh
# History
. ${ZDOTDIR}/settings/historysettings.zsh
# Option Scripts
if [[ -d ${ZDOTDIR}/options ]]; then
  for file in ${ZDOTDIR}/options/*.zsh; do
    . "$file"
  done
fi
# Keybindings
. ${ZDOTDIR}/settings/keybindings.zsh
# Autosuggestions
. ${ZDOTDIR}/functions/zsh-autosuggestions/zsh-autosuggestions.zsh
# GPG
export GPG_TTY=$(tty)
# iTerm2
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.

autoload -Uz compinit

# End of Docker CLI completions
# vim: set et ts=2 sw=2:

