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
            dive
            hadolint
            just
            skopeo
          ];

          PODMAN_COMPOSE_PROVIDER = "${pkgs.podman-compose}/bin/podman-compose";
        };
      }
    );
}
