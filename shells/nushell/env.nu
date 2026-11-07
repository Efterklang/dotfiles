$env.PROMPT_INDICATOR_VI_INSERT = ""
$env.PROMPT_INDICATOR_VI_NORMAL = ""

# ── Environment variables ────────────────────────────────────────────────────
# Maintained at the shell level (they used to be set by a launchd agent).
# XDG_* base-directory variables are intentionally NOT set: each tool falls back
# to its own default location, and install.conf.yaml links configs there.
# Paths are spelled out so tool data stays where it already lives.
load-env {
  EDITOR: "nvim"
  MANPAGER: "nvim +Man!"

  # data
  CARGO_HOME: $"($nu.home-dir)/.local/share/cargo"
  RUSTUP_HOME: $"($nu.home-dir)/.local/share/rustup"
  PYENV_ROOT: $"($nu.home-dir)/.local/share/pyenv"
  PYTHONUSERBASE: $"($nu.home-dir)/.local/share/python"
  WORKON_HOME: $"($nu.home-dir)/.local/share/virtualenvs"
  MACHINE_STORAGE_PATH: $"($nu.home-dir)/.local/share/docker_machine"
  ANDROID_USER_HOME: $"($nu.home-dir)/.local/share/android"
  STACK_ROOT: $"($nu.home-dir)/.local/share/stack"
  # cache
  PYTHONPYCACHEPREFIX: $"($nu.home-dir)/.cache/python"
  MYPY_CACHE_DIR: $"($nu.home-dir)/.cache/mypy"
  NPM_CONFIG_CACHE: $"($nu.home-dir)/.cache/npm"
  # state / history
  LESSHISTFILE: $"($nu.home-dir)/.local/state/less_history"
  NODE_REPL_HISTORY: $"($nu.home-dir)/.local/state/node_repl_history"
  PYTHON_HISTORY: $"($nu.home-dir)/.local/state/python_history"
  # config
  DOCKER_CONFIG: $"($nu.home-dir)/.config/docker"
  FFMPEG_DATADIR: $"($nu.home-dir)/.config/ffmpeg"
  NPM_CONFIG_USERCONFIG: $"($nu.home-dir)/.config/npm/npmrc"
  RIPGREP_CONFIG_PATH: $"($nu.home-dir)/.config/ripgrep/config"
  WAKATIME_HOME: $"($nu.home-dir)/.config/wakatime"
  TOPIARY_CONFIG_FILE: $"($nu.home-dir)/.config/topiary/languages.ncl"
  TOPIARY_LANGUAGE_DIR: $"($nu.home-dir)/.config/topiary/languages"

  # tools
  FZF_DEFAULT_OPTS: ' --info right --prompt "󰥨 Search: " --pointer ">" --border "rounded" --border-label=" 󱉭 FZF " --border-label-pos center --color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 --color=fg:#cdd6f4,header:#f38ba8,info:#b4befe,pointer:#f38ba8 --color=marker:#b4befe,fg+:#cdd6f4,prompt:#b4befe,hl+:#f38ba8 --color=selected-bg:#45475a --multi --layout reverse '
  FZF_DEFAULT_COMMAND: 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
  CARAPACE_MERGEFLAGS: "1"
  CARAPACE_BRIDGES: "fish,zsh"
  GOOGLE_CLOUD_PROJECT: "gen-lang-client-0006538526"
}
