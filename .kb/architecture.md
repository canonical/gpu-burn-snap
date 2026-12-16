# Preface

This document maps the GPU Burn Snap's packaging architecture to its canonical implementation files and upstream project. Consult those sources for exact versions and operational instructions.

IMPORTANT: Read the `.kb/agents.md` file.


# Concepts

## Packaging flow

[`snap/snapcraft.yaml`](../snap/snapcraft.yaml) is the source of truth for snap metadata, build inputs, staged files, supported architectures, runtime command, environment, GPU extension, and plugs. Its `gpu-burn` part fetches the pinned [upstream GPU Burn](https://github.com/wilicc/gpu-burn) revision, builds with `make`, and stages the executable, comparison data, CUDA libraries, and `nvidia-smi`.

The declared app launches the staged executable with the staged `compare.fatbin` file. The snap uses strict confinement and the GPU extension for host GPU integration; review changes to plugs and library handling against the runtime needs.

## Project entry points

- [README](../README.md) - Project purpose, install entry point, CI, and Snap Store links.
- [CONTRIBUTING](../CONTRIBUTING.md) and [`justfile`](../justfile) - Development setup, hooks, and build recipes. Follow these for commands rather than duplicating them here.
- [Upstream README](https://github.com/wilicc/gpu-burn) - GPU Burn usage and behavior; this repository packages upstream rather than maintaining a separate implementation.
