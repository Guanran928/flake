{ lib, inputs, ... }: {
  imports = [
    ../../modules/dn42.nix
    ../../profiles/sing-box-server
    ./disko.nix
    ./hardware-configuration.nix
  ]
  ++ (./services |> lib.fileset.fileFilter (file: file.hasExt "nix") |> lib.fileset.toList)
  ++ (with inputs; [ disko.nixosModules.disko ]);

  _module.args.ports = import ./ports.nix;
  sops.defaultSopsFile = ./secrets.yaml;
  system.stateVersion = "26.11";

  networking.hostName = "lax0";
  services.getty.autologinUser = "root";
}
