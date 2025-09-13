# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
[[ -d ${ZDOTDIR:-~}/.zplugins/zsh-safe-rm ]] || \
  git clone --recursive --depth 1 https://github.com/mattmc3/zsh-safe-rm ${ZDOTDIR:-~}/.zplugins/zsh-safe-rm
source ${ZDOTDIR:-~}/.zplugins/zsh-safe-rm/zsh-safe-rm.plugin.zsh

# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Uncomment the following line to use case-sensitive completion.
CASE_SENSITIVE="true"

plugins=(
  git
  autojump
  zsh-autosuggestions
  aws
  )

source $ZSH/oh-my-zsh.sh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
# ---- Eza (better ls) -----


# bun completions
[ -s "/Users/shanewalker/.bun/_bun" ] && source "/Users/shanewalker/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Setup Compiler paths for readline and openssl
local READLINE_PATH=$(brew --prefix readline)
local OPENSSL_PATH=$(brew --prefix openssl)
export LDFLAGS="-L$READLINE_PATH/lib -L$OPENSSL_PATH/lib"
export CPPFLAGS="-I$READLINE_PATH/include -I$OPENSSL_PATH/include"
export PKG_CONFIG_PATH="$READLINE_PATH/lib/pkgconfig:$OPENSSL_PATH/lib/pkgconfig"

# Use the OpenSSL from Homebrew instead of ruby-build
# Note: the Homebrew version gets updated, the ruby-build version doesn't
export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$OPENSSL_PATH"

# Place openssl@1.1 at the beginning of your PATH (preempt system libs)
export PATH=$OPENSSL_PATH/bin:$PATH
export PATH="$PATH:$HOME/depot_tools"
. "$HOME/.cargo/env"

# pnpm
export PNPM_HOME="/Users/shanewalker/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

rgx() {
  cat <<'EOF'
📚 ripgrep (rg) cheat sheet
──────────────────────────────────────────────
🔍 Basic search (recursive, skips .gitignored files)
  rg "pattern"

🅲 Case-insensitive search
  rg -i "pattern"

📄 Show line numbers (default)
  rg "pattern" file.txt

🖊 Show only matching part of line
  rg -o "pattern"

🔢 Count matches per file
  rg -c "pattern"

⚠️ Invert match (show lines NOT containing)
  rg -v "pattern"

📂 Search only in certain file types
  rg "pattern" --type js
    (list supported types: `rg --type-list`)

📂 Search with glob include/exclude
  rg "pattern" -g "*.ts"
  rg "pattern" -g "!*.test.ts"

🚫 Exclude directories
  rg "pattern" --glob "!node_modules/*"

📑 Regex search (enabled by default)
  rg "foo|bar"

📦 Whole word search
  rg -w "word"

⏹ Stop after first match in each file
  rg -m 1 "pattern"

📂 Search only filenames
  rg -l "pattern"

📂 Search *inside* filenames (not contents)
  rg --files | rg "pattern"

──────────────────────────────────────────────
💡 Tip: Use ripgrep for almost all dev searches — it's 10–100x faster than grep, honors .gitignore, and has saner defaults.
EOF
}

# opencode
export PATH=/Users/shanewalker/.opencode/bin:$PATH
source ~/.zsh/ze-envs.zsh
source ~/.zsh/ghnew.zsh
source ~/.zsh/ghwtf.zsh
source ~/.zsh/aliases.zsh
source ~/.zsh/node-ports.zsh
source ~/.zsh/nuke-node-modules.zsh
