{
  description = "The contract by which whoever starts a Claude session asks the Claude Harness Nexus for its settings.";
  inputs.base.url = "github:LiGoldragon/build-base/a019d3d7daedec5f799fbd11ec85b432a36eb15a";
  inputs.ethos.url = "github:LiGoldragon/ethos-zero/75fa8a10689914efbead641e12c85e787e719a79";
  outputs = { self, base, ethos }: base.lib.workspaceOutputs {
    cargoNix = ./Cargo.nix;
    extraChecks = { pkgs, toolchain, ... }: {
      fmt = pkgs.runCommand "signal-claude-prepare-fmt" { nativeBuildInputs = [ toolchain ]; } ''
        rustfmt --edition 2024 --check ${./src}/lib.rs
        touch "$out"
      '';
      generated = pkgs.runCommand "signal-claude-prepare-generated" {
        nativeBuildInputs = [ ethos.packages.${pkgs.stdenv.hostPlatform.system}.ethos-zero ];
      } ''
        export XDG_CONFIG_HOME=${./checks/configuration}
        ethos-zero "Generate.{ [ ${./ethos}/signal.ethos ] $PWD/generated }"
        diff -u ${./src/generated/signal.rs} generated/signal.rs
        touch "$out"
      '';
    };
    memberChecks = { check, ... }: {
      signal-claude-prepare = check "signal-claude-prepare" [ "datom" ];
    };
  };
}
