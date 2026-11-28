{ config, pkgs, ... }:

let
  vimPlugins = with pkgs.vimPlugins; [
    vim-abolish
    vim-sleuth
    vim-slime
    vim-speeddating
    vim-surround
    vim-unimpaired
  ];

  # nixpkgs ships the latest release (v1.x), which only supports OpenCode v1.
  # main supports OpenCode v2.
  # TODO: Switch back to stable pkgs.vimPlugins.opencode-nvim once a release
  # supporting OpenCode v2 (2.x) lands in nixpkgs.
  opencode-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "opencode.nvim";
    version = "0-unstable-2026-10-30";
    src = pkgs.fetchFromGitHub {
      owner = "nickjvandyke";
      repo = "opencode.nvim";
      rev = "4851ae503585dc5142ad66a98e8952a74e1f7b3a";
      hash = "sha256-Qhn8hGQ/S6SCV0GxsrS8nAPSq0ndwMNaEYhOw0Mv/Pc=";
    };
  };

  toLuaStr = str: str;
  toLuaFile = file: builtins.readFile file;
in
  {
    xdg.configFile."nvim/key-bindings.md".source = ../../key-bindings.md;

    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      initLua = toLuaFile ../../dotfiles/nvim/init.lua;

      withPython3 = false;
      withRuby = false;

      extraPackages = with pkgs; [
        # Rust
        cargo
        clippy
        graphviz
        rust-analyzer
        rustc

        # Elixir
        beamPackages.elixir
        elixir-ls
      ];

      plugins = with pkgs.vimPlugins; [
        nvim-solarized-lua
        # Treesitter and syntax highlighting
        {
          plugin = (nvim-treesitter.withPlugins (p: [
            p.csv
            p.elixir
            p.erlang
            p.heex
            p.javascript
            p.json
            p.just
            p.latex
            p.lua
            p.markdown
            p.markdown_inline
            p.nix
            p.r
            p.ruby
            p.rust
            p.terraform
            p.toml
            p.yaml
          ]));
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/treesitter.lua;
        }

        # LSP, snippet, and autocompletion plugins
        {
          plugin = nvim-lspconfig;
          type = "lua";
          config = (
            (toLuaFile ../../dotfiles/nvim/plugins/lspconfig.lua) + (
              toLuaStr ''
              vim.lsp.config('elixirls', {
                cmd = { "${pkgs.elixir-ls}/bin/elixir-ls" };
              })
              vim.lsp.enable('elixirls')

              -- Format Elixir/Heex buffers with mix format (via elixir-ls) on save
              vim.api.nvim_create_autocmd('LspAttach', {
                callback = function(args)
                  local bufnr = args.buf
                  if vim.bo[bufnr].filetype ~= 'elixir' and vim.bo[bufnr].filetype ~= 'heex' then
                    return
                  end

                  local client = vim.lsp.get_client_by_id(args.data.client_id)
                  if not client or not client:supports_method('textDocument/formatting') then
                    return
                  end

                  vim.api.nvim_create_autocmd('BufWritePre', {
                    buffer = bufnr,
                    callback = function()
                      vim.lsp.buf.format({ bufnr = bufnr, id = client.id })
                    end,
                  })
                end,
              })
              ''
            )
          );
        }
        cmp-nvim-lsp
        cmp_luasnip
        friendly-snippets
        luasnip
        nvim-cmp
        # After nvim-cmp so its config can hook into cmp's setup
        {
          plugin = nvim-autopairs;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/nvim-autopairs.lua;
        }

        # Fuzzy finder
        plenary-nvim # Dependency of telescope
        {
          plugin = telescope-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/telescope.lua;
        }

        # File tree
        {
          plugin = neo-tree-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/neo-tree.lua;
        }
        # neo-tree dependencies
        nui-nvim
        # neo-tree optional dependencies
        nvim-web-devicons
        image-nvim

        # Git
        {
          plugin = gitsigns-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/gitsigns.lua;
        }
        {
          plugin = diffview-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/diffview.lua;
        }

        # AI agents
        {
          plugin = snacks-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/snacks.lua;
        }
        {
          plugin = opencode-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/opencode.lua;
        }

        # Markdown
        {
          plugin = render-markdown-nvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/render-markdown.lua;
        }
        markdown-preview-nvim

        # Rust
        {
          plugin = rustaceanvim;
          type = "lua";
          config = toLuaFile ../../dotfiles/nvim/plugins/rustaceanvim.lua;
        }
      ] ++ vimPlugins;
    };
  }
