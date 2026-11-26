{
  programs.lazyvim = {
    enable = true;

    config = {
      options = ''
        vim.opt.relativenumber = true
        vim.opt.wrap = false
        vim.opt.guifont = "Fira Code Nerd Font:h13"
      '';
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
