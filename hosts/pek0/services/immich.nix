{
  config,
  lib,
  data,
  ...
}:
{
  services.immich = {
    enable = true;
    settings = {
      newVersionCheck = {
        enabled = false;
      };
      oauth = {
        enabled = true;
        clientId = data.oidc.value.immich;
        clientSecret._secret = config.sops.secrets."immich/oidc".path;
        issuerUrl = "https://id.ny4.dev/.well-known/openid-configuration";
      };
      passwordLogin = {
        enabled = false;
      };
      server = {
        externalDomain = "https://immich.ny4.dev";
      };
    };
  };

  sops.secrets."immich/oidc".restartUnits = [
    "immich-server.service"
    "immich-machine-learning.service"
  ];

  # Immich needs to download modules from Hugging Face, which is blocked in Mainland China.
  systemd.services.immich-machine-learning = {
    environment = config.networking.proxy.envVars;
  };

  services.caddy.settings.apps.http.servers.srv0.routes = lib.singleton {
    match = lib.singleton { host = [ "immich.ny4.dev" ]; };
    handle = lib.singleton {
      handler = "reverse_proxy";
      upstreams = [ { dial = "[::1]:${toString config.services.immich.port}"; } ];
    };
  };
}
