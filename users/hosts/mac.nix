{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{

  custom = {
    system = "mac";
    user = "johannes.mueller";
    git.userEmail = "johannes.mueller@freiheit.com";
    ghostty = pkgs.ghostty-bin;
  };

  home.packages = [
    pkgs.graphviz
    pkgs.devcontainer
    pkgs.csharp-ls
    pkgs.docker-sbx
  ];

  programs.git = {
    includes = [
      {
        path = "~/workspace/siemens/.gitconfig";
        condition = "gitdir/i:~/workspace/siemens/";
      }
    ];

    settings = {
      gpg.format = "ssh";
      user.signingkey = "~/.ssh/id_rsa.pub";
      commit.gpgsign = "true";
    };
  };

  programs.lazyvim = {
    extras = {
      lang =
        lib.genAttrs
          [
            "dart"
            "dotnet"
          ]
          (_: {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = true;
          });
    };
  };
}
