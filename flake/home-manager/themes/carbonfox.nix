{ pkgs }: {
  terminal = {
    programs.bat.themes."carbonfox" = {
      src = pkgs.fetchFromGitHub {
        owner = "EdenEast";
        repo = "nightfox.nvim";
        rev = "main";
        sha256 = "sha256-HoZEwncrUnypWxyB+XR0UQDv+tNu1/NbvimxYGb7qu8=";
      };
      file = "extra/carbonfox/carbonfox.tmTheme";
    };
  };
  desktop = {
    gtkThemeSource = "${
      (pkgs.stdenvNoCC.mkDerivation {
        pname = "carbonfox-gtk";
        version = "unstable";

        src = pkgs.fetchFromGitHub {
          owner = "Fausto-Korpsvart";
          repo = "Nightfox-GTK-Theme";
          rev = "f0212f2aa0d3d6cc0b313020d2d0122f313eafc9";
          hash = "sha256-KZR5vuMQnLa7AK77YB11BqgqwQHVVFfIe/rXzcocbwk=";
        };

        nativeBuildInputs = [
          pkgs.sassc
          pkgs.gnome-shell
        ];

        installPhase = ''
          mkdir -p $out/share/themes
          if [ -f themes/install.sh ]; then
            cd themes
          fi
          patchShebangs install.sh
          ./install.sh -n Nightfox -c dark --tweaks carbonfox -d "$out/share/themes"
        '';
      })
    }/share/themes/Nightfox-Dark-Carbonfox";
  };
}
