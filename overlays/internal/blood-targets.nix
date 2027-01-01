# Gives every Blood package cross-built variants, such as `nix build .#hello-blood.wasm`.
final: prev: let
  inherit (final) lib;
  armMusl = final.pkgsCross.aarch64-multiplatform-musl;
in {
  # Static Linux builds need musl laid out the way Debian does it.
  bloodMuslSysroot = final.linkFarm "blood-musl-sysroot" {
    "usr/lib/x86_64-linux-musl" = "${final.musl}/lib";
    "usr/include/x86_64-linux-musl" = "${lib.getDev final.musl}/include";
    "usr/lib/aarch64-linux-musl" = "${armMusl.musl}/lib";
    "usr/include/aarch64-linux-musl" = "${lib.getDev armMusl.musl}/include";
  };
  # Only the command: the full package would also set CC to the ARM compiler in the dev shell.
  bloodArmClang = final.linkFarm "blood-arm-clang" {
    "bin/aarch64-unknown-linux-musl-clang" = "${armMusl.buildPackages.clang}/bin/aarch64-unknown-linux-musl-clang";
  };

  buildBloodPackage = args: let
    build = extra: prev.buildBloodPackage (args // extra);
    env = (args.env or {}) // {BLOOD_MUSL_SYSROOT = final.bloodMuslSysroot;};
  in
    build {
      passthru =
        {wasm = build {target = "wasm32-wasip1";};}
        # Only tested from x86_64 Linux.
        // lib.optionalAttrs (final.stdenv.hostPlatform.system == "x86_64-linux") {
          x86_64-static = build {
            target = "x86_64-unknown-linux-musl";
            inherit env;
          };
          arm64-static = build {
            target = "aarch64-unknown-linux-musl";
            env = env // {BLOOD_CC = "${final.bloodArmClang}/bin/aarch64-unknown-linux-musl-clang";};
            # The tests would be built by the ARM compiler, and can't run here.
            doCheck = false;
          };
        }
        // (args.passthru or {});
    };
}
