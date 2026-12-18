# /etc/skel/.bashrc
#
# This file is sourced by all *interactive* bash shells on startup,
# including some apparently interactive shells such as scp and rcp
# that can't tolerate any output. So make sure this doesn't display
# anything or bad things will happen!

# Test for an interactive shell. There is no need to set anything
# past this point for scp and rcp, and it's important to refrain from
# outputting anything in those cases.
if [[ $- != *i* ]] ; then
	# Shell is non-interactive.  Be done now!
	return
fi

# Export a Firefox variable to use it with Wayland.
if [ "$XDG_SESSION_TYPE" == "wayland" ]; then
	export MOZ_ENABLE_WAYLAND=1
fi

# Check for the ".bash_custom" file.
if [ -f ~/.bash_custom ]; then
	. ~/.bash_custom
fi

# Allow the GNOME Terminal to inherit the previous working
# directory on a new tab. Also allows to get notified of
# long-running commands finishing.
if [ "$TERM" == "xterm-256color" ]; then
	. /etc/profile.d/vte-2.91.sh
fi

# Bash completions for git.
if [ -f /usr/share/bash-completion/completions/git ]; then
	. /usr/share/bash-completion/completions/git
fi

# Show a random colorscript whenever I open the terminal.
colorscript -r

# Cache the GPG key to sign commits with it.
export GPG_TTY=$(tty)