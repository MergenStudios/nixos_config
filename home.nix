# username and home directory are set automatically by the NixOS
# Home Manager module, based on users.users.<name> in configuration.nix.
{ pkgs, ... }:

{
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;

  # --- Programs with Home Manager modules (can be configured later) ---
  programs.firefox.enable = true;
  programs.alacritty.enable = true;
  programs.mpv.enable = true;
  programs.obs-studio.enable = true;

  # --- Plain user packages ---
  home.packages = with pkgs; [
    # Apps
    kdePackages.kate
    kdePackages.filelight
    kdePackages.okular
    kdePackages.kdenlive
    obsidian
    tor-browser
    chromium
    discord
    spotify
    zed-editor
    vscodium
    audacity
    anydesk
    keymapp
    scrcpy

    # Music notation
    musescore
    muse-sounds-manager

    # Dev
    uv
  ];

  # --- KDE Plasma (plasma-manager) ---
  programs.plasma = {
    enable = true;
    # workspace.clickItemTo = "open";
  };
}
