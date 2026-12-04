# nix-templates

## Installation

Nothing to install: use the templates with `nix flake init`.

## Usage

```bash
nix flake init -t github:givensuman/nix-templates        # the default template
nix flake init -t github:givensuman/nix-templates#rust   # a specific template
```

| Template | Dev shell |
| --- | --- |
| `default` | Empty |
| `just` | `just`, with a starter `Justfile` |
| `rust` | `cargo`, `rustc`, `rustfmt`, `clippy`, `rust-analyzer` |
| `go` | `go`, `gopls`, `gotools`, `delve` |
| `python` | `python3`, `uv`, `ruff`, `pyright` |
| `node` | `nodejs`, `pnpm`, `typescript`, `typescript-language-server` |
| `zig` | `zig`, `zls` |
| `deno` | `deno` |
| `docker` | The Docker CLI with Buildx and Compose, `dive`, `skopeo`, `just` |
| `podman` | `podman`, `podman-compose`, `dive`, `skopeo`, `just` |

### Containers

The `docker` template has a starter `Dockerfile` and the `podman` template a `Containerfile`. Both include `compose.yaml` and a `Justfile` with the same commands:

| Command | Does |
| --- | --- |
| `just build` | Builds the image |
| `just run` | Builds and runs it; `just run id` runs another command |
| `just shell` | Opens a shell in the image, with the project mounted at `/work` |
| `just lint` | Lints the `Dockerfile` or `Containerfile` with the [hadolint](https://github.com/hadolint/hadolint) image |
| `just up`, `just down` | Starts and stops the Compose services |
| `just layers` | Explores the image layers with `dive` |

The shells don't set up an engine on the host:

- **Docker** needs a running daemon that your user can reach.
- **Podman** without root, on Linux other than NixOS, needs the host's `newuidmap`, `newgidmap`, and `/etc/subuid` setup. Installing Podman with your distribution's package manager sets these up. On NixOS, enable `virtualisation.podman`.
- On **macOS**, Podman also needs a virtual machine: run `podman machine init`, then `podman machine start`.

## Development

Run `./check.sh` to evaluate every template.

## Requirements

Requires Nix with `experimental-features = nix-command flakes`. Each template includes an `.envrc` for [direnv](https://direnv.net).

## License

[MIT](./LICENSE)
