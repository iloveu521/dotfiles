# Environment shared by interactive Bash and Zsh.

_shell_path_prepend() {
    [ -d "$1" ] || return 0
    case ":${PATH-}:" in
        *":$1:"*) ;;
        *) PATH="$1${PATH:+:$PATH}" ;;
    esac
}

_shell_path_append() {
    [ -d "$1" ] || return 0
    case ":${PATH-}:" in
        *":$1:"*) ;;
        *) PATH="${PATH:+$PATH:}$1" ;;
    esac
}

_shell_path_prepend "$HOME/.npm-global/bin"
_shell_path_prepend /usr/local/cuda/bin
_shell_path_prepend /opt/nvim-linux-x86_64/bin
export PATH

if [ -d /usr/local/cuda ]; then
    export CUDA_HOME=/usr/local/cuda
fi

if [ -d /usr/local/cuda/lib64 ]; then
    case ":${LD_LIBRARY_PATH-}:" in
        *:/usr/local/cuda/lib64:*) ;;
        *) LD_LIBRARY_PATH="/usr/local/cuda/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" ;;
    esac
    export LD_LIBRARY_PATH
fi

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export NVM_DIR="$HOME/.nvm"
export CLAUDE_AUTOCOMPACT_PCT_OVERRIDE=80

# CLI tools do not inherit GNOME's proxy settings automatically. When GNOME is
# set to a manual proxy and its configured HTTP proxy is listening, pass it to
# command-line clients such as Codex and Claude Code.
if command -v gsettings >/dev/null 2>&1 && command -v ss >/dev/null 2>&1; then
    _gnome_proxy_mode=$(gsettings get org.gnome.system.proxy mode 2>/dev/null | tr -d "'")
    if [ "$_gnome_proxy_mode" = manual ] && [ -z "${HTTP_PROXY:-}${http_proxy:-}${HTTPS_PROXY:-}${https_proxy:-}" ]; then
        _gnome_proxy_host=$(gsettings get org.gnome.system.proxy.http host 2>/dev/null | tr -d "'")
        _gnome_proxy_port=$(gsettings get org.gnome.system.proxy.http port 2>/dev/null)
        case "$_gnome_proxy_port" in
            ''|*[!0-9]*) ;;
            *)
                if [ -n "$_gnome_proxy_host" ] && [ "$_gnome_proxy_port" -gt 0 ] && \
                    ss -ltnH "sport = :$_gnome_proxy_port" 2>/dev/null | grep -q .; then
                    _gnome_proxy_url="http://$_gnome_proxy_host:$_gnome_proxy_port"
                    export HTTP_PROXY="$_gnome_proxy_url"
                    export HTTPS_PROXY="$_gnome_proxy_url"
                    export http_proxy="$_gnome_proxy_url"
                    export https_proxy="$_gnome_proxy_url"
                    export NO_PROXY="${NO_PROXY:-localhost,127.0.0.1,::1}"
                    export no_proxy="${no_proxy:-$NO_PROXY}"
                fi
                ;;
        esac
    fi
    unset _gnome_proxy_mode _gnome_proxy_host _gnome_proxy_port _gnome_proxy_url
fi

unset -f _shell_path_prepend _shell_path_append
