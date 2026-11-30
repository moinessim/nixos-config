{ pkgs, ... }:

{
  users.users.ai = {
    group = "devs";
    isNormalUser = true;
    home = "/home/ai";
    createHome = true;
    shell = pkgs.bash;
  };

  # sudo-launched AI sessions must not reuse the desktop user's private runtime.
  systemd.tmpfiles.rules = [ "d /run/ai-runtime 0700 ai devs -" ];

  # Install the system container policy and registry configuration as well as Podman.
  virtualisation.podman.enable = true;

  home-manager.users.ai = import ./home-manager.nix;
}
