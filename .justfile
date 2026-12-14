sh-paths := (
  home_directory() / '.bashrc ' +
  home_directory() / 'bin ' +
  home_directory() / '.profile ' +
  config_directory() / 'bash ' +
  config_directory() / 'profile ' +
  config_directory() / 'sh'
)

[doc('List available tasks.')]
default:
  @just --list

[doc('Lint all supported dotfiles.')]
lint: sh-lint

[doc('Format all supported dotfiles.')]
format: sh-format

[doc('Lint shell-related dotfiles.')]
sh-lint:
  shfmt --list ${SHFMT_FORMATTING_FLAGS} {{sh-paths}}
  vcsh-shellcheck

[doc('Format shell-related dotfiles.')]
sh-format:
  shfmt --write --list ${SHFMT_FORMATTING_FLAGS} {{sh-paths}}
