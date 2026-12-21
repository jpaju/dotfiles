{ config, lib, ... }:
{
  config = lib.mkIf (config.dotfiles.ai.enable && config.dotfiles.ai.work-mcps.enable) {
    dotfiles.ai.mcp.servers.datadog-wolt = {
      url = "https://agent-gateway-service.dashapi.com/v1/mcp/cli-datadog-wolt";
      enabled = false;
      oauth = import ./doordash-agent-gateway-oauth.nix;
    };
    dotfiles.ai.mcp.servers.datadog-deliveroo = {
      url = "https://agent-gateway-service.dashapi.com/v1/mcp/cli-datadog";
      enabled = false;
      oauth = import ./doordash-agent-gateway-oauth.nix;
    };
  };
}
