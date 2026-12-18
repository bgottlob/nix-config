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
      mcp.servers.github = {
        type = "local";
        command = [
          "sh"
          "-c"
          "GITHUB_PERSONAL_ACCESS_TOKEN=$(${pkgs.gh}/bin/gh auth token) exec ${pkgs.github-mcp-server}/bin/github-mcp-server stdio --read-only"
        ];
        timeout = {
          startup = 60000;
          catalog = 60000;
          execution = 120000;
        };
      };
      agent = {
        build.color = "#d33682"; # solarized magenta
        plan.color = "#859900"; # solarized green
      };
    };
  };

  # The TUI replaces the cli.json symlink with a real file; overwrite it on switch
  xdg.configFile."opencode/cli.json".force = true;
}
