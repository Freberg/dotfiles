{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    # ci
    act
    ansible
    devpod
    # misc tooling
    nodejs_24
  ];
}
