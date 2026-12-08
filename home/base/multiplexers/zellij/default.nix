{ config, lib, ... }:
{
  config = lib.mkIf (builtins.elem "zellij" config.dotfiles.multiplexers) {
    programs.zellij.enable = true;

    programs.fish.shellAbbrs = {
      za = "zellij attach";
      zac = "zellij attach (basename (pwd)) --create";
      zls = "zellij list-sessions";
      zkl = "zellij kill-session";
    };

    xdg.configFile."zellij/config.kdl".source = ./config.kdl;
  };
}
