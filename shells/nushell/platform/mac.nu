source ../aliases/lla.nu
source ../aliases/brew.nu

$env.PATH = (
  $env.PATH
  | split row (char esep)
  | uniq
  | prepend ["/Applications/Docker.app/Contents/Resources/bin/" "/Users/gjx/.local/share/npm/bin" $"($env.CARGO_HOME)/bin" "/Users/gjx/.cache/.bun/bin" "/Users/gjx/.spicetify" "/opt/homebrew/opt/openjdk/bin" "/opt/homebrew/bin" "/opt/homebrew/sbin", "/Users/gjx/.local/bin"]
)

$env.HOMEBREW_BAT = "1"
$env.HOMEBREW_NO_AUTO_UPDATE = "1"

alias nu-kill = kill
alias kill = ^kill
# python
alias python = python3
alias pip = pip3

def bundleId [appName] {
  osascript -e $'id of app "($appName)"'
}
