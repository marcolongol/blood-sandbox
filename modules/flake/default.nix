{
  perSystem = {pkgs, ...}: {
    formatter = pkgs.alejandra;

    devShells.default = pkgs.mkShell {
      name = "blood-sandbox";
      packages = [pkgs.blood];
    };
  };
}
