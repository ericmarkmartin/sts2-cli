{
  description = "Reproducible development environment for sts2-cli";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      supportedSystems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          python = pkgs.python3.withPackages (pythonPackages: [
            pythonPackages.pytest
          ]);
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.dotnet-sdk_9
              python
            ];

            DOTNET_CLI_TELEMETRY_OPTOUT = "1";
            DOTNET_NOLOGO = "1";

            shellHook = ''
              export DOTNET_CLI_HOME="''${TMPDIR:-/tmp}/sts2-cli-dotnet"
              export NUGET_PACKAGES="''${NUGET_PACKAGES:-$PWD/.cache/nuget}"
            '';
          };
        });
    };
}
