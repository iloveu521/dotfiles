# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# Shared environment variables and PATH entries.
if [[ -r "$HOME/.config/shell/env.sh" ]]; then
  source "$HOME/.config/shell/env.sh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# Edit ~/.zshrc
# ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# ROS uses shell-specific setup scripts.


# NVM's main script supports Zsh; Bash completion stays in .bashrc.
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
fi

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi
#
#

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# >>> dsh-home zsh setup >>>
# Load plugins installed from the system packages.
if [[ -r /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Enable fast directory jumping with zoxide (use: z <directory>).
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi


# Syntax highlighting must be loaded after the other Zsh setup.
if [[ -r /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
# <<< dsh-home zsh setup <<<

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Alt+i/j/k/l 当方向键用：上 / 左 / 下 / 右。
# 终端把 Alt+<键> 编码成 ESC+<键>，所以绑定的是 ^[i 这种形式。
# 注意：zsh 默认把 ^[l 绑给 down-case-word（光标后单词转小写），这里被覆盖掉了。
bindkey '^[i' up-line-or-history
bindkey '^[j' backward-char
bindkey '^[k' down-line-or-history
bindkey '^[l' forward-char


# >>> bat <<<
export BAT_STYLE="numbers,changes,header"
# 彩色风格man
export MANPAGER="batcat -plman"



# >>> dotfiles rosenv >>>
if [[ -r "$HOME/.config/zsh/ros.zsh" ]]; then
  source "$HOME/.config/zsh/ros.zsh"
fi
# <<< dotfiles rosenv <<<
#
export PATH="$HOME/.local/bin:$PATH"

source ~/.config/zsh/profiles.zsh

eval "$(starship init zsh)"

# >>> VS Code Server download bypass >>>
for _vscode_host in update.code.visualstudio.com vscode.download.prss.microsoft.com; do
  case ",${no_proxy:-}," in
    *",$_vscode_host,"*) ;;
    *) no_proxy="${no_proxy:+$no_proxy,}$_vscode_host" ;;
  esac
done
export no_proxy
export NO_PROXY="$no_proxy"
unset _vscode_host
# <<< VS Code Server download bypass <<<


# >>> BeiBei local proxy >>>
# BeiBei (mixed-port 7892) only exposes its proxy while the client is running.
# Export proxy vars only when the port is listening, and clear stale values
# inherited from an earlier WSL/VS Code session when it is not, so direct
# connections keep working with the proxy closed.
if command -v nc >/dev/null 2>&1 && nc -z -w 1 127.0.0.1 7892 >/dev/null 2>&1; then
  export http_proxy="http://127.0.0.1:7892"
  export https_proxy="$http_proxy"
  export HTTP_PROXY="$http_proxy"
  export HTTPS_PROXY="$http_proxy"
else
  case "${http_proxy:-}${HTTP_PROXY:-}${https_proxy:-}${HTTPS_PROXY:-}" in
    *127.0.0.1:7892*) unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY ;;
  esac
fi
for _bypass in localhost 127.0.0.1 ::1 api.deepseek.com update.code.visualstudio.com vscode.download.prss.microsoft.com .cn .local .hdu.edu.cn; do
  case ",${no_proxy:-}," in
    *",$_bypass,"*) ;;
    *) no_proxy="${no_proxy:+$no_proxy,}$_bypass" ;;
  esac
done
unset _bypass
export no_proxy
export NO_PROXY="$no_proxy"
# <<< BeiBei local proxy <<<


# Added by Antigravity CLI installer
export PATH="/home/gelpup/.local/bin:$PATH"

