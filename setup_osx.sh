#! /bin/sh

# aaron's collection of defaults that he likes for os x

# thnx to @mathias (mths.be) for the idea and some of the defaults

# Expand save panel by default
defaults write -g NSNavPanelExpandedStateForSaveMode -bool true

# Expand print panel by default
defaults write -g PMPrintingExpandedStateForPrint -bool true

# Enable highlight hover effect for the grid view of a stack (Dock)
defaults write com.apple.dock mouse-over-hilte-stack -bool true

# Remove useless icons from Safari’s bookmarks bar
defaults write com.apple.Safari ProxiesInBookmarksBar "()"

# Disable Lion’s press-and-hold for keys in favor of key repeat
defaults write -g ApplePressAndHoldEnabled -bool false

# Show the ~/Library folder
chflags nohidden ~/Library

# Set my friggin host name
scutil --set HostName stacebot

# Homebrew: install what's in the Brewfile, and keep it updated daily
dotfiles_dir="$(cd "$(dirname "$0")" && pwd)"

if command -v brew >/dev/null 2>&1; then
  brew bundle install --file="$dotfiles_dir/home_files/Brewfile"

  agent_label=local.dotfiles.brew-update
  agent_plist="$HOME/Library/LaunchAgents/$agent_label.plist"
  mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
  sed -e "s|__DOTFILES__|$dotfiles_dir|g" -e "s|__HOME__|$HOME|g" \
    "$dotfiles_dir/launchd/$agent_label.plist" > "$agent_plist"
  launchctl bootout "gui/$(id -u)/$agent_label" 2>/dev/null
  launchctl bootstrap "gui/$(id -u)" "$agent_plist"
else
  echo "brew not found; install it from https://brew.sh and re-run $0" >&2
fi
