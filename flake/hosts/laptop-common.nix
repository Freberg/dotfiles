{
  pkgs,
    ...
}:
{
  imports = [
    ./desktop-common.nix
  ];

  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
}
