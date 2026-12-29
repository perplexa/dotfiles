# login shells: /etc/zprofile runs path_helper after .zshenv, which moves the
# system directories in front of ours. put our entries back in front.
dotfiles_path pathfront
