# Preface

Use this checklist when reviewing changes to the snap packaging, project workflow, or documentation. It complements rather than repeats the contributor instructions.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Review scope

- Check that packaging changes preserve a working build and runtime across declared architectures, and that source revisions and build dependencies are intentional.
- Review runtime command, staged files, library paths, GPU integration, plugs, and confinement together when any of them change.
- Check user-facing or contributor-facing changes for consistency with the [README](../README.md), [CONTRIBUTING](../CONTRIBUTING.md), and [`justfile`](../justfile). Use the documented project recipes and hooks when validating changes.

## §2 - Knowledge base maintenance

When a pull request changes facts or guidance recorded in any `.kb/*.md` file, update the affected knowledge-base document in the same pull request. Keep it concise, link to canonical project or upstream sources instead of copying them, and keep the repository [knowledge-base index](../AGENTS.md) synchronized when adding or removing documents.
