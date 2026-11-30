{
  config,
  lib,
  username,
  userhome,
  ...
}:
{
  config = lib.mkIf config.dotfiles.karabiner.enable {
    homebrew.casks = [ "karabiner-elements" ];

    home-manager.users.${username} =
      { config, ... }:
      {
        # Karabiner must be able to write karabiner.json, so it can't live in the read-only nix store.
        # Link the whole directory, not the file: Karabiner doesn't detect changes to a symlinked karabiner.json.
        # https://karabiner-elements.pqrs.org/docs/manual/misc/configuration-file-path/

        # Changes made in the Karabiner UI are written to this repo and show up as uncommitted changes in git.
        # Expects the repo to be checked out at ~/dotfiles in every machine
        xdg.configFile."karabiner".source =
          config.lib.file.mkOutOfStoreSymlink "${userhome}/dotfiles/system/modules/karabiner/config";
      };
  };
}
