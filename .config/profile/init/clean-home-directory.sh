# shellcheck shell=sh

# Keep configuration files, cache files, data files, state files, and other
# files out of the home directory whenever possible, as explained in the "XDG
# Base Directory" ArchWiki page.
#
# https://wiki.archlinux.org/title/XDG_Base_Directory

# Bash
mkdir --parents "$XDG_STATE_HOME/bash"
export HISTFILE="$XDG_STATE_HOME/bash/history"

# Claude
export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"

# CUDA
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv"

# dvdcss
export DVDCSS_CACHE="$XDG_DATA_HOME/dvdcss"

# Node
export NODE_REPL_HISTORY="$XDG_DATA_HOME/node_repl_history"

# NPM
#
# Also see the named file ($XDG_CONFIG_HOME/npm/npmrc), which includes
# additional configuration which is necessary for keeping files out of the home
# directory.
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"

# Python
export PYTHON_HISTORY="$XDG_STATE_HOME/python_history"
export PYTHONPYCACHEPREFIX="$XDG_CACHE_HOME/python"
export PYTHONUSERBASE="$XDG_DATA_HOME/python"

# readline
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"
