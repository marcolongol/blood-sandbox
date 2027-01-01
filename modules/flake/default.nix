{
  inputs,
  lib,
  ...
}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: {
    formatter = pkgs.alejandra;

    devShells.default = inputs.blood-nix.lib.${system}.mkDevShell ({
        src = ../..;
        packages =
          [pkgs.wasmtime]
          ++ lib.optional (system == "x86_64-linux") pkgs.bloodArmClang;
      }
      # Only tested from x86_64 Linux.
      // lib.optionalAttrs (system == "x86_64-linux") {
        BLOOD_MUSL_SYSROOT = pkgs.bloodMuslSysroot;
      });
  };
}
