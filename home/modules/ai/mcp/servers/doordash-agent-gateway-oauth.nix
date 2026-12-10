# The MCP servers are on agent-gateway-service.dashapi.com, which claims to handle login.
# Login is actually handled by identity.doordash.com, and strict clients reject the mismatch.
{
  clientId = "1862264701545476103";
  callbackPort = 53005;
  scopes = [ "mcp:employee:write" ];
  authServerMetadataUrl = "https://identity.doordash.com/.well-known/oauth-authorization-server";
}
