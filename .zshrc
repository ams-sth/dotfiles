. "$HOME/.local/bin/env"
alias python='python3'
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
eval "$($HOME/.local/bin/mise activate zsh)"

# Android SDK (single adb for terminal + Flutter)
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/platform-tools:$PATH"

# Update the IntelliJ (LSP4IJ) language servers in ~/.local/share/*-lsp
lsp-update() {
  for d in ~/.local/share/*-lsp(/); do
    echo "== ${d:t}"
    (cd "$d" && pnpm update "$@")
  done
}

# Full pnpm: redirect npm/npx
alias npm=pnpm
alias npx="pnpm dlx"
