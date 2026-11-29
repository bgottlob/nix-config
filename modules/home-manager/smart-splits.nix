{ lib, pkgs, backend-kitty-src, ... }:

let
  # nixpkgs has smart-splits.nvim, but not its separate Kitty backend.
  smart-splits-backend-kitty = pkgs.vimUtils.buildVimPlugin {
    pname = "smart-splits-backend-kitty";
    version = "0-unstable-${backend-kitty-src.lastModifiedDate}";
    src = backend-kitty-src;
  };
in
{
  programs.neovim.plugins = lib.mkAfter [
    smart-splits-backend-kitty
    {
      plugin = pkgs.vimPlugins.smart-splits-nvim;
      type = "lua";
      config = builtins.readFile ../../dotfiles/nvim/plugins/smart-splits.lua;
    }
  ];

  xdg.configFile = {
    "kitty/smart-splits.conf".source = ../../dotfiles/kitty/smart-splits.conf;
    # Resize Kitty windows with Alt+hjkl when Neovim is not focused.
    "kitty/relative_resize.py".source =
      "${smart-splits-backend-kitty}/kitten/relative_resize.py";
  };

  programs.kitty.extraConfig = lib.mkAfter "include smart-splits.conf";
}
