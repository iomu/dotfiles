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
      lang =
        lib.genAttrs
          [
            "go"
            "rust"
            "dart"
            "nix"
            "docker"
            "dotnet"
            "git"
            "json"
            "markdown"
            "sql"
            "terraform"
            "yaml"
          ]
          (_: {
            enable = true;
            installDependencies = false;
            installRuntimeDependencies = false;
          });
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
