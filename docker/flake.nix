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
        # Only the client: the Docker daemon comes from the host.
        # docker-client includes the buildx and compose plugins.
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            docker-client
            dive # explore image layers
            just
            skopeo # inspect and copy images in registries
          ];
        };
      }
    );
}
