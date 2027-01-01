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

## Update Blood

Blood comes from [blood-nix](https://github.com/grisetio/blood-nix), so don't
use `blood update`. Run this instead, then `blood guide upgrading` to see what
changed:

```sh
nix flake update blood-nix
```
