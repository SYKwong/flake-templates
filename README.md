# flake-templates

[![Documentation](https://img.shields.io/badge/docs-nix.kyle--kwong.com-blue?style=flat-square)](https://nix.kyle-kwong.com/templates/)

Self-contained, system-agnostic Nix flake project templates for playgrounds and projects.

📚 **Documentation:** [**nix.kyle-kwong.com/templates**](https://nix.kyle-kwong.com/templates/)

---

## Available Templates

| Template       | Description                                                                                                                                    | Guide                                                      |
| :------------- | :--------------------------------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------- |
| **`c-clang`**  | C (Clang) playground with Ceedling `1.2.x` (Unity + CMock), `clang` 23, `lldb`/`gdb`, `just`, and `clangd`                                     | [C (Clang)](https://nix.kyle-kwong.com/templates/c/clang/) |
| **`c-gcc`**    | C (GCC) playground with Ceedling `1.2.x` (Unity + CMock), `gcc` 16, `gdb`, `just`, and `clangd`                                                | [C (GCC)](https://nix.kyle-kwong.com/templates/c/gcc/)     |
| **`openscad`** | OpenSCAD (Manifold) parametric 3D CAD project with `openscad-unstable`, `orca-slicer`, `print-profile.json`, `just`, and headless PNG previews | [OpenSCAD](https://nix.kyle-kwong.com/templates/openscad/) |

_(See [`c/README.md`](./c/README.md) for the local C templates quick reference.)_

---

## Quick Start

Create a new project from a template:

```bash
nix flake new -t github:SYKwong/flake-templates#c-clang my-c-test
cd my-c-test
direnv allow  # omit if whitelisted in direnv.toml, or run: nix develop
```

---

## Development

Common repository tasks are defined in [`justfile`](./justfile) (`just --list`):

```bash
just format         # Format Markdown, Nix, and justfiles via treefmt-nix
just check          # Verify formatting (nix fmt -- --fail-on-change) and evaluate root + template flakes across all systems
just test           # Smoke-test all language templates in their devShells
just update-flakes  # Update root and template flake.lock files
```

See [**CI & Automation**](https://nix.kyle-kwong.com/templates/ci/) for PR checks, automated dependency updates, and docs site sync.
