{ pkgs, username, fullName, hostname, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # --- Boot ---
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";
  boot.loader.grub.useOSProber = true;

  # --- Networking ---
  networking.hostName = hostname;
  networking.networkmanager.enable = true;

  # --- Nix ---
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # --- Locale / time ---
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # --- Desktop ---
  services.xserver.enable = false; # Wayland only
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = {
    layout = "de";
    variant = "";
  };
  console.keyMap = "de";

  # --- VM guest integration ---
  services.spice-vdagentd.enable = true;
  services.qemuGuest.enable = true;

  # --- Services ---
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings.PasswordAuthentication = true;
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # --- User ---
  # Home Manager picks up the username and home directory from here,
  # so home.nix doesn't need to repeat them.
  users.users.${username} = {
    isNormalUser = true;
    description = fullName;
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # --- System-wide packages: basic CLI tools ---
  environment.systemPackages = with pkgs; [
    git
    zip
    ripgrep
    fd
    eza
    htop
    btop
    gcc
  ];

  # Neovim as a module so it can also be the default $EDITOR
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # Steam needs system-level support (32-bit graphics libs, udev rules, firewall)
  programs.steam.enable = true;

  # Do NOT change this after install (see `man configuration.nix`).
  system.stateVersion = "26.05";
}
