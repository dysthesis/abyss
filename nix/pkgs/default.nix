{
  perSystem = {
    craneLib,
    commonArgs,
    cargoArtifacts,
    ...
  }: let
    buildPkg = name: cargoExtraArgs:
      craneLib.buildPackage (
        commonArgs
        // {
          inherit cargoArtifacts;
          pname = name;
          cargoExtraArgs = cargoExtraArgs;
          CARGO_PROFILE = "release";
        }
      );
  in let
    abyss-cli = buildPkg "abyss-cli" "-p abyss-cli";
  in {
    packages = {
      inherit abyss-cli;
      default = abyss-cli;
    };

    apps = {
      abyss-cli = {
        type = "app";
        program = "${abyss-cli}/bin/abyss-cli";
      };
    };
  };
}
