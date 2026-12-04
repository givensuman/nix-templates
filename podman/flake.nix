{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      utils,
    }:
    utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            podman
            podman-compose
            dive # explore image layers
            just
            skopeo # inspect and copy images in registries
          ];

          # Otherwise `podman compose` may pick an installed docker-compose
          PODMAN_COMPOSE_PROVIDER = "${pkgs.podman-compose}/bin/podman-compose";
        };
      }
    );
}
