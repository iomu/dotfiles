{
  programs.rex.enable = false;

  # Run your personal Rex server. Linux only.
  services.rex.enable = false;

  # home-manager writes ~/.ssh/config only when this is on, and
  # programs.rex adds the ssh guard to it.
  programs.ssh = {
    enable = true;
    includes = ["/Users/jo/.colima/ssh_config"];
  };
}
