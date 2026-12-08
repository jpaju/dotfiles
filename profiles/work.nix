{ ... }:
{
  imports = [ ./common.nix ];

  dotfiles = {
    browsers = [ "google-chrome" ];

    multiplexers = [
      "herdr"
      "zellij"
    ];

    # Utilities
    _1password.enable = true;
    ai.enable = true;
    ai.work-mcps.enable = true;
    google.enable = true;
    karabiner.enable = true;
    secrets.enable = true;
    terminal.enable = true;
    wolt-tools.enable = true;

    # Technologies
    aws.enable = true;
    docker.enable = true;
    github.enable = true;
    http.enable = true;
    k8s.enable = true;
    kafka.enable = false;
    postgres.enable = true;
    protobuf.enable = true;
    snowflake.enable = true;

    # Programming languages
    go.enable = true;
    gradle.enable = true;
    java.enable = true;
    kotlin.enable = true;
    python.enable = true;
    scala.enable = true;
    terraform.enable = true;
    typescript.enable = true;
  };
}
