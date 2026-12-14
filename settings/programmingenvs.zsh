# programmingenvs.zsh
# @ashellwig
# Purpose: Provide access to package manager attached to
#       programming environments



# --- Perl [Language] ---
# CPAN
## Environment Variables
PATH="/${HOME}/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="/${HOME}/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="/${HOME}/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"/${HOME}/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=/${HOME}/perl5"; export PERL_MM_OPT;

# --- Java [Language] ---
export JAVA_HOME=$(/usr/libexec/java_home -v 17)

# --- LaTeX [Language] ---
# export TEXDIR='/usr/local/texlive/2018'
# export TEXMFLOCAL='/usr/local/share/texmf:/usr/share/texmf'
# export TEXMFSYSVAR='/var/lib/texmf'
# export TEXMFSYSCONFIG='/etc/texmf'
# export TEXMFVAR="${HOME}/.texlive/texmf-var"
# export TEXMFCONFIG="${HOME}/.texlive/texmf-config"
# export TEXMFHOME="${HOME}/texmf"

# --- Python [Language] ---
# Conda
## >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/ashton.hellwig/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/ashton.hellwig/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/ashton.hellwig/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/ashton.hellwig/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<
## Conda Completions
### Load Completions
fpath+=${ZDOTDIR}/functions/conda_zsh_completion
### Clean conda package cache
function conda-clear-zsh-cache() {
  if [[ -e "${ZDOTDIR}/.zcompcache" || -e "~/.zcompcache" ]]; then
    echo -e "\033[1;33mClearing conda from cache...\033[0m\n"
    sed -i '/^_conda/ d' "${ZDOTDIR}/.zcompcache" \
      || sed -i '/^_conda/ d' "~/.zcompcache"
  else
    echo -e "\033[1;31m.zcompcache not found\033[0m"
    return 0
  fi
}
# pip zsh completion
function _pip_completion() {
  local words cword
  read -Ac words
  read -cn cword
  reply=($(COMP_WORDS="$words[*]" \
    COMP_CWORD=$((cword - 1)) \
    PIP_AUTO_COMPLETE=1 $words[1]))
}
compctl -K _pip_completion pip

# --- BATS [Tool] ----
export BATS_LIB_PATH="$HOME/.local/lib"

# --- AWS Vault [Tool] ---
export AWS_VAULT_KEYCHAIN_NAME=login
export AWS_VAULT_PROMPT=osascript

# --- FF QA [Environment] ---
# Defines the location of ForeFlight configuration files
export FOREFLIGHT_SERVER_DIR=/Users/Ashton.Hellwig/foreflight
# Defines the location of ForeFlight configuration files
export FOREFLIGHT_SERVER_DIR=/Users/Ashton.Hellwig/foreflight

# --- Maven 3.9 for `ff-server` ---
# Matches CI; 3.10 breaks the ff-server build.
export M2_HOME="$HOME/.local/opt/apache-maven-3.9.11"

# --- Rust ---
export RUSTUP_HOME="$HOME/.rustup"
export CARGO_HOME="$HOME/.cargo"

# --- .NET ---
export DOTNET_ROOT="/opt/homebrew/opt/dotnet/libexec"

# # --- Android [Environment] ---
# export ANDROID_SDK_ROOT="/${HOME}/Android/Sdk"
# export ANDROID_HOME="/${HOME}/Android/Sdk"

# --- Ruby [Language] ---
# RVM
# We have to source it last, so we will just use a variablet to configure
# whether or not to run its init script at the end of ../.zshrc
#export INIT_RVM_USER=false

# --- Homebrew [Package Manager] ---
# eval "$(/opt/homebrew/bin/brew shellenv)"

# --- Flutter [Framework] ---
## Check if already added to $PATH, if not, add it
# [[ ":$PATH:" != *":${HOME}/SDKs/flutter/bin:" ]] && PATH="${PATH}:${HOME}/SDKs/flutter/bin"

# --- Windows Development ---
# Config
# export DOTNET_ROOT='/usr/share/dotnet/sdk/9.0.105'
# export DOTNET_ROOT='/usr/share/dotnet'
# export DOTNET_CLI_TELEMETRY_OPTOUT=1
# export MSBuildSDKsPath="$(echo /usr/share/dotnet/sdk/9.0.105/Sdks)"

# vim: set et ts=2 sw=2 ft=zsh:
