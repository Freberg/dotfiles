{ lib, pkgs, pkgsUnstable, ... }:
let
  nvimPlugins = with pkgsUnstable.vimPlugins; {
    # plugin dependencies
    "rcarriga/nvim-dap-ui" = nvim-dap-ui;
    "nvim-mini/mini.icons" = mini-icons;
    "nvim-neotest/nvim-nio" = nvim-nio;
    "nvim-lua/plenary.nvim" = plenary-nvim;
    "nvim-telescope/telescope-fzf-native.nvim" = telescope-fzf-native-nvim;
    "hrsh7th/nvim-cmp" = nvim-cmp;
    "hrsh7th/cmp-nvim-lsp" = cmp-nvim-lsp;
    "nvim-tree/nvim-web-devicons" = nvim-web-devicons;
    # plugins
    "folke/lazy.nvim" = lazy-nvim;
    "numToStr/Comment.nvim" = comment-nvim;
    "stevearc/conform.nvim" = conform-nvim;
    "folke/flash.nvim" = flash-nvim;
    "lewis6991/gitsigns.nvim" = gitsigns-nvim;
    "ThePrimeagen/harpoon" = harpoon;
    "nvim-lualine/lualine.nvim" = lualine-nvim;
    "nvim-mini/mini.move" = mini-move;
    "nvim-mini/mini.pairs" = mini-pairs;
    "nvim-mini/mini.surround" = mini-surround;
    "mfussenegger/nvim-dap" = nvim-dap;
    "mfussenegger/nvim-jdtls" = nvim-jdtls;
    "neovim/nvim-lspconfig" = nvim-lspconfig;
    "nvim-treesitter/nvim-treesitter" = nvim-treesitter;
    "refractalize/oil-git-status.nvim" = oil-git-status-nvim;
    "stevearc/oil.nvim" = oil-nvim;
    "nvim-telescope/telescope.nvim" = telescope-nvim;
    "folke/trouble.nvim" = trouble-nvim;
    # themes
    "EdenEast/nightfox.nvim" = nightfox-nvim.overrideAttrs (old: {
      # check is failing - remove once fixed upstream
      nvimSkipModules = (old.nvimSkipModules or [ ]) ++ [ "nightfox.lib.vim.init" ];
    });
    "Mofiqul/dracula.nvim" = dracula-nvim;
    "neanias/everforest-nvim" = everforest;
    "ellisonleao/gruvbox.nvim" = gruvbox-nvim;
    "rebelot/kanagawa.nvim" = kanagawa-nvim;
    "shaunsingh/nord.nvim" = nord-nvim;
    "folke/tokyonight.nvim" = tokyonight-nvim;
  };

  luaPluginMap = ''
    return {
    ${lib.concatStringsSep "\n" (
      lib.mapAttrsToList (repoOrName: drv: ''  ["${repoOrName}"] = "${drv}",'') nvimPlugins
    )}
    }
  '';
in
{
  xdg.configFile."nvim/lua/nix_plugins.lua".text = luaPluginMap;
  home.packages = with pkgs; [
    # plugin dependencies
    ripgrep
    gnumake
    luarocks
    pkgsUnstable.tree-sitter
    # lsps
    dockerfile-language-server
    docker-compose-language-service
    vscode-extensions.vscjava.vscode-java-debug
    pkgsUnstable.vscode-extensions.vscjava.vscode-java-test
    lua-language-server
    nixd
    pyright
    bash-language-server
    vscode-css-languageserver
    # formatters
    nixfmt
    prettier
    ruff
    shfmt
    # neovim
    pkgsUnstable.neovim
  ];
}
