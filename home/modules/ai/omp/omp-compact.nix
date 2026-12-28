{
  config,
  lib,
  pkgs,
  ...
}:
let
  ompCompact = pkgs.fetchFromGitHub {
    owner = "arksdev";
    repo = "omp-compact";
    rev = "v3.0.2";
    hash = "sha256-hWpSXGL2X2ke8P6B6BVGNtp0J92pxugpjadfpGJOWWU=";
  };
in
{
  config = lib.mkIf config.programs.omp.enable {
    programs.omp.settings = {
      extensionRenderers.transcriptPresenters = true;
      extensions = [ "${ompCompact}/.omp-plugin/index.ts" ];
    };
  };
}
