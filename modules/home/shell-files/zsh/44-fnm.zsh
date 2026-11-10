# fnm (Fast Node Manager)
# Guard: re-running `fnm env` mints a new multishell dir each time (stale dirs pile up on reload)
if [[ -z "$FNM_MULTISHELL_PATH" ]]; then
	export PATH="$HOME/.local/share/fnm:$PATH"
	eval "$(fnm env --shell zsh)"
fi
