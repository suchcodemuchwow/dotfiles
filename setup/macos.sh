#!/bin/bash

# macOS defaults. Optional: run by hand and review first (NOT called from setup.sh).
# Pruned against macOS 27: obsolete, SIP-blocked and security-lowering tweaks were removed.
# Original: https://mths.be/macos

# Ask for the administrator password upfront (needed for systemsetup / pmset)
sudo -v

# Keep-alive: update existing `sudo` time stamp until this script has finished
while true; do
  sudo -n true
  sleep 60
  kill -0 "$$" || exit
done 2> /dev/null &

###############################################################################
# General UI/UX                                                               #
###############################################################################

# Disable opening and closing window animations
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false

# Increase window resize speed for Cocoa applications
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# Automatically quit printer app once the print jobs complete
defaults write com.apple.print.PrintingPrefs "Quit When Finished" -bool true

# Display ASCII control characters using caret notation in standard text views
defaults write NSGlobalDomain NSTextShowsControlCharacters -bool true

# Disable Resume system-wide
defaults write NSGlobalDomain NSQuitAlwaysKeepsWindows -bool false

# Disable the crash reporter
defaults write com.apple.CrashReporter DialogType -string "none"

# Save new documents to disk, not iCloud
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Don't reopen windows when logging back in
defaults write com.apple.loginwindow TALLogoutSavesState -bool false

# Appearance: Graphite
defaults write -g AppleAquaColorVariant -int 6

# Highlight color: Blue
defaults write -g AppleHighlightColor -string '0.698039 0.843137 1.000000 Blue'

###############################################################################
# Keyboard, language and region                                               #
###############################################################################

# Enable full keyboard access for all controls (e.g. Tab in modal dialogs)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Very fast key repeat; keys repeat instead of showing the accent popup
defaults write NSGlobalDomain KeyRepeat -int 1
defaults write NSGlobalDomain InitialKeyRepeat -int 10
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# No smart quotes, smart dashes, automatic period or auto-capitalization
# (they corrupt code and commands pasted or typed into native text fields)
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

# Turn off inline predictive text (gray ghost-text suggestions)
# NOTE: key known from earlier macOS versions, not verified on macOS 27
defaults write -g NSAutomaticInlinePredictionEnabled -bool false

# Scrolling: natural scrolling off; clicking a scrollbar jumps to that spot
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
defaults write NSGlobalDomain AppleScrollerPagingBehavior -bool true

# Drag windows from anywhere with Ctrl+Cmd held down
defaults write -g NSWindowShouldDragOnGesture -bool true

# Turn off the Spotlight Cmd+Space shortcut so Raycast can use it
# (needs a logout to take effect)
plist="$HOME/Library/Preferences/com.apple.symbolichotkeys.plist"
/usr/libexec/PlistBuddy -c "Set :AppleSymbolicHotKeys:64:enabled false" "$plist" 2> /dev/null \
  || { /usr/libexec/PlistBuddy -c "Add :AppleSymbolicHotKeys:64 dict" "$plist" 2> /dev/null; \
       /usr/libexec/PlistBuddy -c "Add :AppleSymbolicHotKeys:64:enabled bool false" "$plist"; }
unset plist

# Language and text formats (match this Mac: English UI, Swedish region formats)
defaults write NSGlobalDomain AppleLanguages -array "en"
defaults write NSGlobalDomain AppleLocale -string "en_001@currency=sek;rg=sezzzz"
defaults write NSGlobalDomain AppleMeasurementUnits -string "Centimeters"
defaults write NSGlobalDomain AppleMetricUnits -bool true

# Set the timezone; see `sudo systemsetup -listtimezones` for other values
sudo systemsetup -settimezone "Europe/Stockholm" > /dev/null

# Disable auto-correct
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# Check spelling as you type (also in web views)
defaults write -g CheckSpellingWhileTyping -bool true
defaults write -g WebContinuousSpellCheckingEnabled -bool true

###############################################################################
# Screen                                                                      #
###############################################################################

# Require password immediately after sleep or screen saver begins
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# Save screenshots to ~/Pictures/screenshots, as PNG
mkdir -p "$HOME/Pictures/screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/screenshots"
defaults write com.apple.screencapture type -string "png"

###############################################################################
# Privacy                                                                     #
###############################################################################

# Opt out of Siri data sharing and personalized ads
defaults write com.apple.assistant.support "Siri Data Sharing Opt-In Status" -int 2
defaults write com.apple.AdLib allowApplePersonalizedAdvertising -bool false

###############################################################################
# Finder                                                                      #
###############################################################################

# Allow quitting via Cmd+Q (this also hides desktop icons)
defaults write com.apple.finder QuitMenuItem -bool true

# Disable window animations and Get Info animations
defaults write com.apple.finder DisableAllAnimations -bool true

# Show hidden files and all filename extensions
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show status bar and path bar
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder ShowPathbar -bool true

# Allow text selection in Quick Look
defaults write com.apple.finder QLEnableTextSelection -bool true

# Search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Disable the warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Avoid creating .DS_Store files on network volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Automatically open a new Finder window when a volume is mounted
defaults write com.apple.frameworks.diskimages auto-open-ro-root -bool true
defaults write com.apple.frameworks.diskimages auto-open-rw-root -bool true
defaults write com.apple.finder OpenWindowForNewRemovableDisk -bool true

# Use list view in all Finder windows by default
# (other view modes: `icnv`, `clmv`, `Flwv`)
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Finder: disable sounds
defaults write com.apple.finder FinderSounds -bool false

# Keep folders on top when sorting; show the full POSIX path in the window title
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true

# New Finder windows open the Home folder
defaults write com.apple.finder NewWindowTarget -string "PfHm"

# Avoid creating .DS_Store files on USB drives
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Automatically remove items from the Trash after 30 days
defaults write com.apple.finder FXRemoveOldTrashItems -bool true

# Show the ~/Library folder
chflags nohidden ~/Library

###############################################################################
# Dock                                                                        #
###############################################################################

# Set the icon size of Dock items to 60 pixels
defaults write com.apple.dock tilesize -int 60

# Enable spring loading for all Dock items
defaults write com.apple.dock enable-spring-load-actions-on-all-items -bool true

# Show indicator lights for open applications in the Dock
defaults write com.apple.dock show-process-indicators -bool true

# Don't animate opening applications from the Dock
defaults write com.apple.dock launchanim -bool false

# Speed up Mission Control animations; group windows by application
defaults write com.apple.dock expose-animation-duration -float 0.1
defaults write com.apple.dock expose-group-by-app -bool true

# Dock auto-hide: off (delay and animation set to 0 in case you turn it on)
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0

# Disable icon bouncing
defaults write com.apple.dock no-bouncing -bool true

# Enable Space switching on Command-Tab
defaults write com.apple.dock workspaces-auto-swoosh -bool true

# Show only active applications
defaults write com.apple.dock static-only -bool true

# Don't rearrange Spaces based on most recent use
defaults write com.apple.dock mru-spaces -bool false

# Minimize windows into their application icon
defaults write com.apple.dock minimize-to-application -bool true

# Don't show recent applications in the Dock
defaults write com.apple.dock show-recents -bool false

###############################################################################
# Menu bar                                                                    #
###############################################################################

# Tighter menu bar item spacing (helps with the notch when many apps live there)
# Applied after SystemUIServer restarts / next login
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 6
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 6

###############################################################################
# Safari, Terminal, TextEdit, Time Machine                                    #
###############################################################################

# Safari: home page (Raindrop)
defaults write com.apple.Safari HomePage -string "https://app.raindrop.io/my/0/%E2%9D%A4%EF%B8%8F"

# Safari: enable the Develop menu and the Web Inspector
defaults write com.apple.Safari IncludeDevelopMenu -bool true
defaults write com.apple.Safari WebKitDeveloperExtrasEnabledPreferenceKey -bool true
defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled -bool true

# Add a context menu item for showing the Web Inspector in web views
defaults write NSGlobalDomain WebKitDeveloperExtras -bool true

# Only use UTF-8 in Terminal.app
defaults write com.apple.terminal StringEncodings -array 4

# TextEdit: use plain text mode for new documents
defaults write com.apple.TextEdit RichText -int 0

# Prevent Time Machine from prompting to use new hard drives as backup volume
defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true

###############################################################################
# Power                                                                       #
###############################################################################

# Battery: sleep 10 min, display sleep 5 min, disk sleep 10 min, slightly dim display
sudo pmset -b sleep 10
sudo pmset -b displaysleep 5
sudo pmset -b disksleep 10
sudo pmset -b lessbright 1

# Power adapter: sleep 30 min, disk sleep 10 min, no wake for network access
sudo pmset -c sleep 30
sudo pmset -c disksleep 10
sudo pmset -c womp 0

###############################################################################
# Apply                                                                       #
###############################################################################

for app in "Dock" "Finder" "SystemUIServer"; do
  killall "$app" > /dev/null 2>&1
done

echo "Done. Note that some of these changes require a logout/restart to take effect."
