sh-paths := (
  home_directory() / '.bashrc ' +
  home_directory() / 'bin ' +
  home_directory() / '.profile ' +
  config_directory() / 'bash ' +
  config_directory() / 'profile ' +
  config_directory() / 'sh'
)

lua-paths := (
  config_directory() / 'nvim'
)

[doc('List available tasks.')]
default:
  @just --list

[doc('Lint all supported dotfiles.')]
lint: sh-lint lua-lint

[doc('Format all supported dotfiles.')]
format: sh-format lua-format

[doc('Lint shell-related dotfiles.')]
sh-lint:
  shfmt --list ${SHFMT_FORMATTING_FLAGS} {{sh-paths}}
  vcsh-shellcheck

[doc('Format shell-related dotfiles.')]
sh-format:
  shfmt --write --list ${SHFMT_FORMATTING_FLAGS} {{sh-paths}}

[doc('Lint Lua files.')]
lua-lint:
  stylua --allow-hidden --check {{lua-paths}}
  @echo 'INFO: Some Lua files in "$XDG_CONFIG_HOME/nvim" are being ignored.'
  @echo 'INFO: Remove this reminder when they are no longer being ignored.'

[doc('Format Lua files.')]
lua-format:
  stylua --allow-hidden {{lua-paths}}
  @echo 'INFO: Some Lua files in "$XDG_CONFIG_HOME/nvim" are being ignored.'
  @echo 'INFO: Remove this reminder when they are no longer being ignored.'
