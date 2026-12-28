# AI harnesses

AI configuration is defined once and shared across Claude Code, Codex, OpenCode and oh-my-pi (omp). This makes it easy to try out different harnesses.

## How it works

Shared configuration is exposed as Nix options under `dotfiles.ai`. Any module can add to them, and each harness module reads from them. Harnesses don't need to know about each other, and adding a new one doesn't require touching the shared definitions.

### MCP servers

`dotfiles.ai.mcp.servers` describes remote MCP servers in a harness-neutral format: URL, headers, bearer token and OAuth client. Each harness module translates it into its own config format.

We use our own format because harnesses name the same settings differently and use different syntax for env vars in headers. Home Manager's shared MCP integration doesn't handle the latter.

### Secrets

Secrets must not end up in the Nix store, so servers only refer to them by env var name. Two Nix options make the values available to the harnesses: `dotfiles.ai.mcp.secretEnv` and `dotfiles.ai.mcp.secretEnvExports`.

An MCP server and the secrets it needs are defined in one place:

```nix
dotfiles.ai.mcp = {
  servers.example = {
    url = "https://mcp.example.com/mcp";
    bearerTokenEnv = "EXAMPLE_API_KEY";
  };

  secretEnv.EXAMPLE_API_KEY = config.secrets.example_api_key;
};
```

Every harness picks them up automatically by including `secretEnvExports` in its wrapper script:

```nix
pkgs.writeShellScriptBin "harness" ''
  ${config.dotfiles.ai.mcp.secretEnvExports}
  exec ${pkgs.harness}/bin/harness "$@"
'';
```

## Limitations

- Servers with `enabled = false` are only disabled in OpenCode. Other harnesses enable all of them
- `oauth.authServerMetadataUrl` only takes effect in Claude Code and OpenCode
- Codex doesn't support custom commands
