{
  pkgs ? import <nixpkgs> { },
  cmd ? [
    "pi"
  ],
}:

import ./podman-sandbox.nix {
  inherit pkgs cmd;
  extraMounts = [
    {
      src = "/home/${builtins.getEnv "USER"}/.pi";
      dst = "/home/sandbox/.pi";
      readonly = false;
    }
  ];
}
