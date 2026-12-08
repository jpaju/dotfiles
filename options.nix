{ lib, ... }:
{
  options.dotfiles = {
    browsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "List of browser cask names to install via Homebrew";
    };

    multiplexers = lib.mkOption {
      type = lib.types.listOf (
        lib.types.enum [
          "herdr"
          "rex"
          "zellij"
        ]
      );
      default = [ ];
      description = "List of terminal multiplexers to enable";
    };

    # AI
    ai.enable = lib.mkEnableOption "AI coding tools";
    ai.work-mcps.enable = lib.mkEnableOption "Work-specific MCPs";

    # Utilities
    _1password.enable = lib.mkEnableOption "1Password password manager";
    communication.enable = lib.mkEnableOption "Communication apps";
    google.enable = lib.mkEnableOption "Google Workspace CLI";
    homelab.enable = lib.mkEnableOption "Homelab SSH hosts";
    karabiner.enable = lib.mkEnableOption "Karabiner-Elements";
    media.enable = lib.mkEnableOption "Media apps";
    network-tools.enable = lib.mkEnableOption "Network tools";
    remote-access.enable = lib.mkEnableOption "Remote access tools";
    secrets.enable = lib.mkEnableOption "Secrets management (sops-nix)";
    terminal.enable = lib.mkEnableOption "Terminals";
    wolt-tools.enable = lib.mkEnableOption "Wolt tools";
    home-automation.enable = lib.mkEnableOption "Home automation tools";

    # Technologies
    aws.enable = lib.mkEnableOption "AWS tools";
    docker.enable = lib.mkEnableOption "Docker and container tools";
    github.enable = lib.mkEnableOption "GitHub CLI tools";
    http.enable = lib.mkEnableOption "HTTP tools";
    k8s.enable = lib.mkEnableOption "Kubernetes tools";
    kafka.enable = lib.mkEnableOption "Kafka tools";
    mqtt.enable = lib.mkEnableOption "MQTT tools";
    postgres.enable = lib.mkEnableOption "PostgreSQL tools";
    protobuf.enable = lib.mkEnableOption "Protobuf and gRPC tools";
    snowflake.enable = lib.mkEnableOption "Snowflake tools";

    # Programming languages
    elm.enable = lib.mkEnableOption "Elm tools";
    go.enable = lib.mkEnableOption "Go tools";
    gradle.enable = lib.mkEnableOption "Gradle build tools";
    java.enable = lib.mkEnableOption "Java/JVM tools";
    kotlin.enable = lib.mkEnableOption "Kotlin tools";
    python.enable = lib.mkEnableOption "Python tools";
    rust.enable = lib.mkEnableOption "Rust tools";
    scala.enable = lib.mkEnableOption "Scala tools";
    terraform.enable = lib.mkEnableOption "Terraform tools";
    typescript.enable = lib.mkEnableOption "TypeScript tools";

    # 3D printing
    _3dprinting.slicers.enable = lib.mkEnableOption "3D printing slicers";
    _3dprinting.cad.enable = lib.mkEnableOption "CAD software";
  };
}
