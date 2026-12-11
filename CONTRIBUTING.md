# Contributing to GPU Burn Snap

## Recommendations

### Just

This project provides [just] recipes. You can install `just` as a snap:

```shell
sudo snap install --classic just
```

Then install development dependencies with:

```shell
just setup
```

See `just` to list the recipes and `just --usage <recipe>` to get information about a recipe.

### Pre-commit

This project provides [pre-commit] hooks. Install the hooks with:

```shell
just install-hooks
```

You can also run the hooks on demand:

```shell
just pre-commit
```

## Packaging

Build the snap package:

```shell
just snap
```

The above command will create a file in the format of `gpu-burn_<version>_<arch>.snap`. Install the snap:

```shell
sudo snap install --dangerous gpu-burn*.snap
```

[just]: https://github.com/casey/just
[pre-commit]: https://pre-commit.com
