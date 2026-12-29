# perplexa's dotfiles

## Requirements

The following requirements must be met for these dotfiles.

* [starship][1] prompt
* [gruvbox colors][2] for your terminal emulator

## Installation

Clone this repository: `git clone https://github.com/perplexa/dotfiles.git` and `cd dotfiles`.

Run `git submodule update --init --recursive --progress` inside the repository to fetch the plugins at their pinned commits.

Run `./bin/ln-dotfiles` to symlink the dotfiles to `$HOME` (`--dry-run` shows what it would do).
Existing files are moved to `~/.dotfiles-backup/`, and an empty `~/.exports` is created for machine-local environment variables if it does not exist.

## Screenshot

![Screenshot](https://i.imgur.com/Y4ggG2v.png)


[1]: https://starship.rs
[2]: https://github.com/morhetz/gruvbox-contrib
