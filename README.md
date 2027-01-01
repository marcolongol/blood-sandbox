# blood-sandbox

A place to try out [Blood](https://blood-lang.org), a pre-alpha language that
compiles to native code and WebAssembly.

```sh
direnv allow   # or: nix develop
blood test
blood run hello_blood.main
nix run .#hello-blood
```

Use `blood` while you work, since it's incremental. `nix run` does a clean
release build and runs the tests first.

## Add a project

Each folder in `packages/` is both a Blood package and a flake package.

1. Run `blood new packages/my-idea`.
2. Copy `packages/hello-blood/default.nix` into it and change `pname`.
3. Run `git add packages/my-idea`, or Nix won't see it.

If it has dependencies (`blood pkg add csv`), add
`lockFile = ../../package.lock;` to its `default.nix` and `git add package.lock`.

Don't reuse a name that nixpkgs already has, such as `hello`.

`blood guide` explains the language, and `blood pkg search` lists the
first-party packages.

## Build for other systems

Every project in `packages/` has these variants:

| Target | Nix | In the dev shell: `blood build hello_blood.main -o FILE` plus |
|---|---|---|
| WebAssembly (WASI) | `nix build .#hello-blood.wasm` | `--target wasm32-wasip1` |
| x86 Linux, static | `nix build .#hello-blood.x86_64-static` | `--target x86_64-unknown-linux-musl` |
| ARM Linux, static | `nix build .#hello-blood.arm64-static` | `--target aarch64-unknown-linux-musl`, with `BLOOD_CC=aarch64-unknown-linux-musl-clang` set |

Run WebAssembly with `wasmtime FILE`. The static builds are single files that
run on any distro, and can only be built on x86_64 Linux. Nix runs the
project's tests first, except for ARM.

## Update Blood

Blood comes from [blood-nix](https://github.com/grisetio/blood-nix), so don't
use `blood update`. Run this instead, then `blood guide upgrading` to see what
changed:

```sh
nix flake update blood-nix
```
