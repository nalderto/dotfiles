# Prefer tmux on PATH, but check the standard Homebrew locations
for tmux_command in tmux /opt/homebrew/bin/tmux /usr/local/bin/tmux; do
	if command -v "$tmux_command" >/dev/null 2>&1; then
		# Attach to existing session if present, name session "main"
		exec "$tmux_command" new -A -s main
	fi
done

# Fallback to usable terminal if tmux is not installed
exec /bin/zsh -l
