# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
];

systemd.user.services.skwd-walld.path = [ "/run/current-system/sw" ];
systemd.user.services.skwd-walld = {
    description = "skwd-wall daemon";
    after = [ "graphical-session.target" ];
	    wantedBy = [ "default.target" ];
    serviceConfig = {
      ExecStart = "/run/current-system/sw/bin/skwd-walld --wait-for-session";
      Restart = "on-failure";
    };
  };

systemd.tmpfiles.rules = [
  "d /home/matteo/.config 0755 matteo users -"
  "d /home/matteo/.config/niri 0755 matteo users -"
  "d /home/matteo/.config/kitty 0755 matteo users -"
  "d /home/matteo/.config/quickshell 0755 matteo users -"
  "d /home/matteo/.config/zen 0755 matteo users -"
  "d /home/matteo/.config/zen/default 0755 matteo users -"
  "d /home/matteo/.config/zen/default/chrome 0755 matteo users -"
  "f /home/matteo/.config/niri/colors.kdl 0644 matteo users -"
  "f /home/matteo/.config/kitty/colors.conf 0644 matteo users -"
  "f /home/matteo/.config/quickshell/colors.json 0644 matteo users - {}"
  "f /home/matteo/.config/zen/default/chrome/matugen-chrome.css 0644 matteo users -"
  "f /home/matteo/.config/zen/default/chrome/matugen-content.css 0644 matteo users -"
];

programs.dconf = {
  enable = true;
  profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
      locks = [ "/org/gnome/desktop/interface/color-scheme" ];
    }
  ];
};

xdg.portal = {
  enable = true;
  extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
};

environment.sessionVariables = {
  MOZ_LEGACY_PROFILES = "1";
};

environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/dotfiles";
  };

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 5;
  boot.loader.efi.canTouchEfiVariables = true; 
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.loader.systemd-boot.configurationLimit = 5;

boot.loader.systemd-boot.extraInstallCommands = ''
  for f in /boot/loader/entries/nixos-*.conf; do
    line=$(${pkgs.gnugrep}/bin/grep -E '^version Generation [0-9]+' "$f" || true)
    if [ -n "$line" ]; then
      gen=$(echo "$line" | ${pkgs.gnused}/bin/sed -E 's/^version Generation ([0-9]+).*/\1/')
      date=$(echo "$line" | ${pkgs.gnused}/bin/sed -E 's/.*built on ([0-9]{4})-([0-9]{2})-([0-9]{2}).*/\3\/\2\/\1/')
      sort_num=$(printf "%06d" $((999999 - gen)))
      ${pkgs.gnused}/bin/sed -i \
        -e "s|^title .*|title NixOS ($gen), $date|" \
        -e "s|^sort-key .*|sort-key nixos-$sort_num|" \
        -e "/^version /d" \
        "$f"
    fi
  done
'';

  hardware.enableRedistributableFirmware = true;
  hardware.usb-modeswitch.enable = true;
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Rome";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "it_IT.UTF-8";
    LC_IDENTIFICATION = "it_IT.UTF-8";
    LC_MEASUREMENT = "it_IT.UTF-8";
    LC_MONETARY = "it_IT.UTF-8";
    LC_NAME = "it_IT.UTF-8";
    LC_NUMERIC = "it_IT.UTF-8";
    LC_PAPER = "it_IT.UTF-8";
    LC_TELEPHONE = "it_IT.UTF-8";
    LC_TIME = "it_IT.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "uk";

  # Define a user account. Don't forget to set a password with ‘passwd’.
 users.users."matteo" = {
  isNormalUser = true;
  description = "Matteo";
  extraGroups = [ "networkmanager" "wheel" ];
  packages = with pkgs; [];

maid = {
    file.xdg_config = {
"niri/config.kdl".source = ./config/niri/config.kdl;
"quickshell".source = "{{home}}/dotfiles/config/quickshell";
"kitty".source = "{{home}}/dotfiles/config/kitty";
"nvim".source = "{{home}}/dotfiles/config/nvim";

"gtk-3.0/settings.ini".source = "{{home}}/dotfiles/config/gtk-3.0/settings.ini";
"gtk-4.0/settings.ini".source = "{{home}}/dotfiles/config/gtk-4.0/settings.ini";

"zen/profiles.ini".source = "{{home}}/dotfiles/config/zen/profiles.ini";
"zen/default/chrome".source = "{{home}}/dotfiles/config/zen/chrome";
"zen/default/user.js".source = "{{home}}/dotfiles/config/zen/user.js";

"skwd-wall-v2/config.json".source = "{{home}}/dotfiles/config/skwdwallv2/config.json";

"matugen/config.toml".source = "{{home}}/dotfiles/config/matugen/config.toml";
    };

    file.home = {
      ".zshrc".source = "{{home}}/dotfiles/config/zsh/.zshrc";
    };
  };
};
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  

  services.displayManager.ly = {
  enable = true;
  settings = {
    save = true;
    load = true;
  };
};

systemd.user.paths.matugen-wallpaper-watch = {
  description = "Watch skwd-wall-v2 last-applied.json for wallpaper changes";
  wantedBy = [ "default.target" ];
  pathConfig = {
    PathChanged = "%h/.cache/skwd-wall-v2/last-applied.json";
  };
};

systemd.user.services.matugen-wallpaper-watch = {
  description = "Run matugen on skwd-wall-v2 wallpaper change";
  path = [ pkgs.jq pkgs.matugen ];
  serviceConfig = {
    Type = "oneshot";
    ExecStart = pkgs.writeShellScript "run-matugen-from-skwd" ''
      WALL=$(jq -r '.any.path // .landscape.path // .portrait.path // empty' "$HOME/.cache/skwd-wall-v2/last-applied.json")
      if [ -n "$WALL" ] && [ -f "$WALL" ]; then
        matugen image "$WALL" -m dark -t scheme-fidelity --source-color-index 0
      fi
    '';
  };
};

programs.niri.enable = true;
services.displayManager.defaultSession = "niri";

programs.zsh = {
  enable = true;
  enableCompletion = true;
  autosuggestions.enable = true;
  syntaxHighlighting.enable = true;
};

users.defaultUserShell = pkgs.zsh;

fonts.packages = with pkgs; [
  nerd-fonts.space-mono
];

  nix.settings.experimental-features = [ "nix-command" "flakes"];

  environment.systemPackages = with pkgs; [
  matugen
  quickshell
  git
  kitty
  fuzzel
  nix-search-cli
  usbutils
  inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  inputs.skwd-wall.packages.${pkgs.stdenv.hostPlatform.system}.default

 # Nvim
   neovim
   gcc
   tree-sitter

];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}
