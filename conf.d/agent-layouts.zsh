# Functions defined under `emulate ksh -c` keep ksh emulation (0-based
# arrays, printf -v) whenever they run.
[[ -f $HOME/.config/shell/agent-layouts.sh ]] && emulate ksh -c 'source $HOME/.config/shell/agent-layouts.sh'
