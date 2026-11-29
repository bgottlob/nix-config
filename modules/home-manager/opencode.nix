{ pkgs, ... }:

{
  programs.opencode = {
    enable = true;
    cli.theme = {
      name = "system";
      mode = "system";
    };
    # Make transcript scrolling easier to follow in the embedded TUI
    cli.scroll.acceleration = true;
    cli.session.scrollbar = true;
    cli.keybinds = {
      # Vim-like line scrolling; move end-of-line editing out of Ctrl+E
      "session.line.up" = "ctrl+y";
      "session.line.down" = "ctrl+e";
      "input.line.end" = "ctrl+alt+e";
    };
    settings = {
      autoupdate = false;
      # Ask before editing files so opencode.nvim can show each proposed edit
      # as a diff to accept or reject
      permissions = [
        { action = "edit"; resource = "*"; effect = "ask"; }
      ];
      agent = {
        build.color = "#d33682"; # solarized magenta
        plan.color = "#859900"; # solarized green
      };
    };
  };
}
