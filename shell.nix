let
  rev = "f13cc2263db2091fb4650f8029eb334455cbde33";
  sha256 = "101xhac7fam2s52l79qrajwx95svjpipr0jhvc54r0f0hz2ajhri";

  nixPkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
    inherit sha256;
  }) { };

  helm-unittest = import ./nix/helm-unittest.nix;
in
nixPkgs.mkShell (
  with nixPkgs;
  {
    packages = [
      (wrapHelm kubernetes-helm {
        plugins = [
          (callPackage helm-unittest { })
          kubernetes-helmPlugins.helm-schema
        ];
      })
      gnumake
      k3d
      kubeconform
      kubectl
      nixfmt
      nodejs_26
      unixtools.watch
    ];
  }
)
