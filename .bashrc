# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
#if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
#    debian_chroot=$(cat /etc/debian_chroot)
#fi

# set a fancy prompt (non-color, unless we know we "want" color)
#case "$TERM" in
#    xterm-color|*-256color) color_prompt=yes;;
#esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

#if [ -n "$force_color_prompt" ]; then
#    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        # We have color support; assume it's compliant with Ecma-48
        # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
        # a case would tend to support setf rather than setaf.)
#       color_prompt=yes
#    else
#       color_prompt=
#    fi
#fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
#case "$TERM" in
#xterm*|rxvt*)
#    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
#    ;;
#*)
#    ;;
#esac

# enable color support of ls and also add handy aliases
#if [ -x /usr/bin/dircolors ]; then
#    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    #alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    #alias grep='grep --color=auto'
    #alias fgrep='fgrep --color=auto'
    #alias egrep='egrep --color=auto'
#fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
#alias ll='ls -l'
#alias la='ls -A'
#alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Custom prompt script
# Same as aliases, you can put a script for a dynamic and
# interactive customized prompt for your terminal, instead
# of polluting your ~/.bashrc even more. The file for this is
# ~/.bash_prompt, as described in the sourcing script bellow.

if [ -f ~/.bash_prompt ]; then
    . ~/.bash_prompt
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

#export LESS_TERMCAP_mb=$'\e[1;31m'
#export LESS_TERMCAP_md=$'\e[1;31m'
#export LESS_TERMCAP_me=$'\e[0m'
#export LESS_TERMCAP_se=$'\e[0m'
#export LESS_TERMCAP_so=$'\e[1;33;44m'
#export LESS_TERMCAP_ue=$'\e[0m'
#export LESS_TERMCAP_us=$'\e[4;1;32m'
#export LESS_TERMCAP_mr=$'\e[7m'
#export LESS_TERMCAP_mh=$'\e[2m'
#export LESS_TERMCAP_ZN=$'\e[74m'
#export LESS_TERMCAP_ZV=$'\e[75m'
#export LESS_TERMCAP_ZO=$'\e[73m'
#export LESS_TERMCAP_ZW=$'\e[75m'
#export MANPAGER='less'

# locate and set default editor
if command -v nano >/dev/null 2>&1; then
    export EDITOR="nano"
else
    echo "editor nano not found, using vi"
    export EDITOR="vi" # fallback
fi

# locate and set default C and C++ compiler toolchain
if command -v clang >/dev/null 2>&1; then
    export CC="clang"
elif command -v gcc >/dev/null 2>&1; then
    export CC="gcc"
elif command -v zig >/dev/null 2>&1; then
    export CC="zig cc"
    export CXX="zig c++"
else
    export CC="cc"
    printf "No C compiler found, defaulting to CC=\"cc\".\n"
fi

if command -v clang++ >/dev/null 2>&1; then
    export CXX="clang++"
elif command -v g++ >/dev/null 2>&1; then
    export CXX="g++"
# already checked as a C compiler
#elif command -v zig >/dev/null 2>&1; then
#    export CXX="zig c++"
else
    export CXX="c++"
    printf "No C++ compiler found, defaulting to CXX=\"c++\".\n"
fi

# use gnu assembler by default
export AS="as"

# prefer lld, fallback to ld
if command -v ld.lld >/dev/null 2>&1; then
    export LD="ld.lld"
else
    export LD="ld"
fi

# set (or append) default flags for C and C++ compilation
export CFLAGS="\
-Wall \
-Wextra \
-Wpedantic \
-Warray-bounds \
-Wconversion \
-Wsign-conversion \
-Wformat=2 \
-Wshadow \
-Wnull-dereference \
-Wdouble-promotion \
-Wundef \
-Wwrite-strings \
-Wpointer-arith \
-Wcast-align \
-Wvla \
$CFLAGS"

export CXXFLAGS="$CFLAGS $CXXFLAGS"

# splash screen
if [[ $SHLVL -le 2 ]]; then
    if command -v fastfetch >/dev/null 2>&1; then
        fastfetch
    elif command -v neofetch >/dev/null 2>&1; then
        neofetch
    fi
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        printf "\n      \"I use %s btw\"\n" $ID
    fi
fi
