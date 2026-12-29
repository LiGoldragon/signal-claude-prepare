{
  description = "The contract by which whoever starts a Claude session asks the Claude Harness Nexus for its settings.";
  inputs.base.url = "github:LiGoldragon/build-base/a019d3d7daedec5f799fbd11ec85b432a36eb15a";
  inputs.logos.url = "github:LiGoldragon/logos-zero/750804a0b434367d558c5fd5ab0a198effc6ccd2";
  outputs = { self, base, logos }: base.lib.workspaceOutputs {
    cargoNix = ./Cargo.nix;
    extraChecks = { pkgs, toolchain, ... }: {
      fmt = pkgs.runCommand "signal-claude-prepare-fmt" { nativeBuildInputs = [ toolchain ]; } ''
        rustfmt --edition 2024 --check ${./src}/lib.rs
        touch "$out"
      '';
      generated = pkgs.runCommand "signal-claude-prepare-generated" {
        nativeBuildInputs = [ logos.packages.${pkgs.stdenv.hostPlatform.system}.logos-zero ];
      } ''
        export XDG_CONFIG_HOME=${./checks/configuration}
        logos-zero "Generate.{ [ ${./logos}/signal.logos ] $PWD/generated }"
        diff -u ${./src/generated/signal.rs} generated/signal.rs
        touch "$out"
      '';
    };
    memberChecks = { check, ... }: {
      signal-claude-prepare = check "signal-claude-prepare" [ "datom" ];
    };
  };
}
