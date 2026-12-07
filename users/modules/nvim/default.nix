{ lib, ... }: {
  programs.lazyvim = {
    enable = true;

    config = {
      options = ''
        vim.opt.relativenumber = true
        vim.opt.wrap = false
        vim.opt.guifont = "Fira Code Nerd Font:h13"
        vim.g.trouble_lualine = false
      '';
    };

    extras = {
      lang = lib.mergeAttrs
        (lib.genAttrs
          [
            "go"
            "rust"
            "dart"
            "dotnet"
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
          "catppuccin/nvim",
          opts = { flavour = "mocha" },
        }
      '';
    };
  };
}
