# Set up environment.  Sourced on login.

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
export PATH="${HOME}/.local/bin:${PATH}"
export LANG=en_US.UTF-8
#export TZ=
export SHELL=/bin/zsh
export PAGER=less
export EDITOR=vim
export VISUAL=vim
export BROWSER=firefox

CONFIG="${XDG_CONFIG_HOME:-${HOME}/.config}"
STATE="${XDG_STATE_HOME:-${HOME}/.local/state}"
CACHE="${XDG_CACHE_HOME:-${HOME}/.cache}"

export LESSHISTFILE=-
export CALCHISTFILE="${STATE}/calc/history"
export _JAVA_AWT_WM_NONREPARENTING=1

if [ -z "${WAYLAND_DISPLAY-}" ] && [ -z "${DISPLAY-}" ] && [ "$(tty)" = /dev/tty1 ]; then
	mv -f -- "${CACHE}/dwl.log" "${CACHE}/dwl.log.old"
	exec dwl -s "${CONFIG}/dwlrc" > "${CACHE}/dwl.log" 2>&1
fi
