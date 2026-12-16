# Preface

This document outlines how CI uses Testflinger to smoke-test the GPU Burn snap on Canonical lab hardware. The workflow and job template are the sources of truth for the current matrix and exact commands.

IMPORTANT: Read the `.kb/agents.md` file.


# Concepts

## CI orchestration

The `test` job in [`.github/workflows/ci.yaml`](../.github/workflows/ci.yaml) runs after the architecture-matrix build and upload jobs. Its matrix selects a Testflinger queue, Ubuntu distro, and snap architecture for each device run. The job substitutes those values and the workflow run identifiers into [`.github/testflinger/job.yaml.in`](../.github/testflinger/job.yaml.in), then submits the generated job through the Testflinger GitHub Actions integration and waits for its result.

Before submission, CI creates a single-use Testflinger secret containing the workflow token, scoped to the run, matrix job, and attempt. The device uses it to read the matching `snap-<arch>` artifact from that workflow run. CI deletes the secret afterward, including when submission fails.

## Device smoke test

The Testflinger job provisions the requested distro, installs the certification lab helper commands, updates the system and snaps, installs the recommended NVIDIA driver, and reboots. It records basic hardware and OS information for the test log.

After reboot, the device downloads the snap artifact for its architecture, installs it with `snap install --dangerous`, connects the `hardware-observe` interface, and runs `gpu-burn 10`. A successful command is the smoke-test signal that the packaged app can run against the lab GPU; this is not a benchmark or a comprehensive hardware-compatibility test.

Change the workflow matrix to target different queues, distros, or architectures. Change the job template to alter device setup or smoke-test behavior; keep the artifact name and run ID aligned with the build workflow so the test consumes the snap produced by that same CI run.
