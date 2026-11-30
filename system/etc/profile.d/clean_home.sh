# Prevent recursive invocation if sourced again via /etc/profile.d/
if [ -n "${__CLEAN_HOME_SOURCED:-}" ]; then
    return 0 2>/dev/null || exit 0
fi
export __CLEAN_HOME_SOURCED=1

# If /etc/profile has not run yet (e.g. started via --init-file), source it first.
# Detection: shopt login_shell is unset in non-login shells started via --init-file.
if [ -r /etc/profile ]; then
    if [ -n "${BASH_VERSION:-}" ]; then
        if ! shopt -q login_shell 2>/dev/null; then
            . /etc/profile
        fi
    elif [ -z "${LOGNAME:-}" ] && [ -z "${USER:-}" ]; then
        . /etc/profile
    fi
fi

# XDG Base Directory Specification
# https://specifications.freedesktop.org/basedir-spec/latest

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-${HOME}/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-${HOME}/.local/state}"
test -d "${HOME}/.local/bin" && PATH="${HOME}/.local/bin:${PATH}"; export PATH

# Shell Configurations in XDG_CONFIG_HOME

test -r "${XDG_CONFIG_HOME}/sh/profile" && . "${XDG_CONFIG_HOME}/sh/profile"

if [ -n "$BASH_VERSION" ]
then
    test -r "${XDG_CONFIG_HOME}/sh/bash_profile" && . "${XDG_CONFIG_HOME}/sh/bash_profile"
elif [ -n "$KSH_VERSION" ]
then
    test -r "${XDG_CONFIG_HOME}/sh/ksh_profile" && . "${XDG_CONFIG_HOME}/sh/ksh_profile"
fi
