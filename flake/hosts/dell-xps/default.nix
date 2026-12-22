{ username, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./nvidia.nix
    ../laptop-common.nix
  ];
  
  home-manager.users.${username} = {
    imports = [
      ./home.nix
    ];
  };
}
