{ lib, ... }: {
  programs.lazyvim = {
    enable = true;

    config = {
      options = ''
        vim.opt.relativenumber = true
        vim.opt.wrap = false
        vim.opt.guifont = "Fira Code Nerd Font:h13"
        vim.g.trouble_lualine = false
        vim.opt.list = false
        vim.opt.listchars = {
            tab = '>·',
            trail = '~',
            extends = '>',
            precedes = '<',
            nbsp = "+"
        }
      '';
    };

    extras = {
      lang = lib.mergeAttrs
        (lib.genAttrs
          [
            "go"
            "rust"
          ]
          (_: {
            enable = true;
            installDependencies = false;
            installRuntimeDependencies = false;
          })) (lib.genAttrs
          [
            "nix"
            "docker"
            "git"
            "json"
            "markdown"
            "sql"
            "terraform"
            "yaml"
          ]
          (_: {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = false;
          }));

      editor = {
        mini-files.enable = true;
      };
    };

    plugins = {
      colorscheme = ''
        return {
          {
            "catppuccin/nvim",
            opts = { flavour = "mocha" },
          },
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "catppuccin",
            },
          }
        }
      '';

      lsp = ''
        return {
          "neovim/nvim-lspconfig",
          opts = {
            inlay_hints = {
              enabled = false
            }
          }
        }
      '';

      markdown = ''
        return {
          {
            "MeanderingProgrammer/render-markdown.nvim",
            lazy = false,
            config = function(_, opts)
              require("render-markdown").setup(opts)
            end,
          },
        }
      '';
    };
  };
}
