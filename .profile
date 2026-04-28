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

STATE="${XDG_STATE_HOME:-${HOME}/.local/state}"

export LESSHISTFILE=-
export CALCHISTFILE="${STATE}/calc/history"
export _JAVA_AWT_WM_NONREPARENTING=1
