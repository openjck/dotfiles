# Automatically create and attach to a new tmux session.
if __command_exists tmux &&
  [[ ! $TERM =~ screen ]] &&
  [[ ! $TERM =~ tmux ]] &&
  [[ -z $TMUX ]]; then
  exec tmux && exit
fi
