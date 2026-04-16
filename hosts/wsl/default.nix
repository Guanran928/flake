{ inputs, pkgs, ... }:
{
  imports = [ inputs.nixos-wsl.nixosModules.default ];

  wsl = {
    enable = true;
    defaultUser = "nixos";
  };

  # pkgs.throne on host
  networking.proxy = {
    httpProxy = "http://127.0.0.1:2080";
    httpsProxy = "http://127.0.0.1:2080";
  };

  programs.nix-ld = {
    enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # neovim has some issues with my keyboard layout & WSL
  # e.g. I'm not able to type '!'
  programs.vim = {
    enable = true;
    defaultEditor = true;
  };

  environment.systemPackages = with pkgs; [
    git
    gh
    opencode
    nil
    nixfmt
    eza
    ripgrep
    fd
    fzf
    lazygit
    wget
  ];

  programs.fish.shellAliases = {
    eza = "eza --icons auto";
    ls = "eza";
    ll = "eza -l";
    la = "eza -a";
    lt = "eza --tree";
    lla = "eza -la";
  };

  programs.fish.enable = true;
  programs.starship.enable = true;
  users.users.nixos.shell = pkgs.fish;

  nix = {
    package = pkgs.nixVersions.latest;

    # Disable nix-channel
    channel.enable = false;
  };

  nix.settings = {
    substituters = [ "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" ];
    trusted-public-keys = [ "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=" ];
    trusted-users = [ "@wheel" ];
    experimental-features = [
      "flakes"
      "nix-command"
      "pipe-operators"
    ];
  };

  services = {
    userborn.enable = true;
  };

  # system = {
  #   nixos-init.enable = true;
  # };

  system.stateVersion = "25.11";
}
