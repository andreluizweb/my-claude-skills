#!/bin/bash
input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')
model=$(echo "$input" | jq -r '.model.display_name // ""')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

user=$(whoami)
host=$(hostname -s)
dir=$(basename "$cwd")

# Powerline arrow
ARROW=''

# ANSI colors
FG_BLACK='\e[30m'
FG_WHITE='\e[97m'
BG_BLUE='\e[44m'
BG_CYAN='\e[46m'
BG_YELLOW='\e[43m'
BG_MAGENTA='\e[45m'
BG_GREEN='\e[42m'
BG_DARK='\e[48;5;235m'
FG_BLUE='\e[34m'
FG_CYAN='\e[36m'
FG_YELLOW='\e[33m'
FG_MAGENTA='\e[35m'
FG_GREEN='\e[32m'
FG_DARK='\e[38;5;235m'
RST='\e[0m'

# Nerd Font icons
I_USER=''
I_FOLDER=''
I_BRANCH=''
I_PKG=''
I_ROBOT=''
I_CHART=''
I_CLOCK=''

# Git branch
git_branch=""
if git -C "$cwd" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git_branch=$(git -C "$cwd" symbolic-ref --short HEAD 2>/dev/null || git -C "$cwd" rev-parse --short HEAD 2>/dev/null)
fi

# Package version
pkg_version=""
pkg_search="$cwd"
while [ "$pkg_search" != "/" ]; do
  if [ -f "${pkg_search}/package.json" ]; then
    pkg_version=$(jq -r '.version // empty' "${pkg_search}/package.json" 2>/dev/null)
    break
  fi
  pkg_search=$(dirname "$pkg_search")
done

datetime=$(date "+%d/%m/%Y %H:%M:%S")

out=""
out+="${BG_BLUE}${FG_BLACK} ${I_USER} ${user}@${host} "
out+="${BG_CYAN}${FG_BLUE}${ARROW}${FG_BLACK} ${I_FOLDER} ${dir} "

if [ -n "$git_branch" ]; then
  out+="${BG_YELLOW}${FG_CYAN}${ARROW}${FG_BLACK} ${I_BRANCH} ${git_branch} "
  prev_fg="${FG_YELLOW}"
else
  prev_fg="${FG_CYAN}"
fi

if [ -n "$pkg_version" ]; then
  out+="${BG_MAGENTA}${prev_fg}${ARROW}${FG_BLACK} ${I_PKG} v${pkg_version} "
  prev_fg="${FG_MAGENTA}"
fi

if [ -n "$model" ]; then
  out+="${BG_DARK}${prev_fg}${ARROW}${FG_WHITE} ${I_ROBOT} ${model} "
  prev_fg="${FG_DARK}"
fi

if [ -n "$used" ]; then
  out+="${BG_GREEN}${prev_fg}${ARROW}${FG_BLACK} ${I_CHART} ctx: ${used}% "
  prev_fg="${FG_GREEN}"
fi

out+="${RST}${prev_fg}${ARROW}${RST}  ${I_CLOCK} ${datetime}"

builtin printf '%b' "$out"
