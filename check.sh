#!/usr/bin/env bash
# Evaluate the dev shells of every template. Needs flakes enabled.
set -euo pipefail
cd "$(dirname "$0")"

system=$(nix eval --raw --impure --expr builtins.currentSystem)

for flake in */flake.nix; do
	template=${flake%/flake.nix}
	echo "== $template"

	# Every template must also be listed in the root flake
	nix eval --raw ".#templates.$template.description" >/dev/null

	nix eval --raw --no-write-lock-file "path:$PWD/$template#devShells.$system" \
		--apply 'shells: assert shells ? default; toString (map (shell: shell.drvPath) (builtins.attrValues shells))' >/dev/null
done
