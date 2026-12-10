{ config, lib, ... }:
{
  config = lib.mkIf (config.dotfiles.ai.enable && config.dotfiles.ai.work-mcps.enable) {
    dotfiles.ai.mcp.servers.observability = {
      url = "https://agent-gateway-service.dashapi.com/v1/mcp/observability-mcp-mcp-server";
      enabled = false;
      oauth = import ./doordash-agent-gateway-oauth.nix;
    };
  };
}
