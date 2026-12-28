{
  lib,
  config,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.dotfiles.wolt-tools.enable {
    # AWS SSO configuration
    programs.fish = {
      shellInit = "aws-sso-configurator completion fish | source";
      shellAbbrs.asso = "aws-sso-configurator";
    };

    home.packages = with pkgs; [
      gnupg
      vault
    ];
  };
}
