# locales
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# root of the dotfiles repository (this file is a symlink into it)
DOTFILES="${${(%):-%x}:A:h}"

# load exports, aliases and functions
source ~/.exports
source ~/.aliases
source ~/.functions

# apply the extra $PATH entries using the given function (pathadd or pathfront);
# later entries end up in front of earlier ones
dotfiles_path() {
  local add="$1"
  $add /opt/homebrew/opt/rustup/bin
  $add /opt/homebrew/bin
  $add /opt/homebrew/sbin
  $add /usr/local/opt/gnu-getopt/bin
  $add /usr/local/opt/libpq/bin
  $add ~/.local/bin
  $add "$DOTFILES/bin"
  $add ~/.cargo/bin
  $add ~/.krew/bin
  $add /Applications/Obsidian.app/Contents/MacOS
}

# non-login shells (scripts, `ssh host cmd`) only read this file
dotfiles_path pathadd
