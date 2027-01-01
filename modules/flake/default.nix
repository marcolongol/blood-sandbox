{lib, ...}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: {
    formatter = pkgs.alejandra;

    devShells.default = pkgs.mkShell ({
        name = "blood-sandbox";
        packages =
          [pkgs.blood pkgs.wasmtime]
          ++ lib.optional (system == "x86_64-linux") pkgs.bloodArmClang;
      }
      # Only tested from x86_64 Linux.
      // lib.optionalAttrs (system == "x86_64-linux") {
        BLOOD_MUSL_SYSROOT = pkgs.bloodMuslSysroot;
      });
  };
}
