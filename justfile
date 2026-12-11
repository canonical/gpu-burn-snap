[doc('Describe usage and list the available recipes.')]
help:
    @echo '{{ BOLD }}GPU Burn Snap{{ NORMAL }}'
    @echo
    @just --list --unsorted
    @echo
    @echo 'To see specific usage of a recipe, run {{ CYAN }}just --usage <recipe>{{ NORMAL }}.'

[confirm('Install development dependencies?')]
[doc('Install development dependencies.')]
setup:
    sudo snap install --classic snapcraft
    sudo snap install --classic uv

pre-commit := `command -v prek || echo "uvx prek"`

[doc('Install pre-commit hooks.')]
install-hooks:
    @{{ pre-commit }} install --overwrite

alias prek := pre-commit

[doc('Run pre-commit hooks.')]
[positional-arguments]
pre-commit *args:
    @{{ pre-commit }} run "$@"

[doc('Build the snap package.')]
snap:
    @snapcraft pack

[doc('Clean build artifacts.')]
clean:
    -@rm -rf *.snap
