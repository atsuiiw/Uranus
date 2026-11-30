{ config, pkgs, ... }:
let
  myAliases = {
    ll = "ls -l";
    ".." = "cd ..";
  };
in
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "atsuiiw";
  home.homeDirectory = "/home/atsuiiw";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    pkgs.hello

    # Used by the waybar custom/mpris module to read/control media players
    pkgs.playerctl
    pkgs.jq

    pkgs.fzf
    pkgs.ripgrep
    pkgs.fd
    pkgs.bat
    pkgs.eza
    pkgs.btop
    pkgs.fastfetch
    pkgs.hyprsunset
    pkgs.networkmanager_dmenu

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')l
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/atsuiiw/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };
#services.hyprpaper = {
#	enable = true;
#	settings = {
#   preload = [
#			"~/Pictures/wallpapers/wallhaven-mlolyk.png"
#		];
#	wallpaper = [	
#			",~/Pictures/wallpapers/wallhaven-mlolyk.png"
#		];
#	};
#};


  programs.bash = {
    enable=true;
    shellAliases = myAliases;
  };

  programs.zsh = {
    enable=true;
    shellAliases = myAliases;
  };
  home.file.".config/hypr/hyprland.lua".source = ./hypr/hyprland.lua;
  home.file.".config/hypr/hyprpaper.lua".source = ./hypr/hyprpaper.lua;
  home.file.".config/rofi".source = ./rofi;
  home.file.".config/waybar".source = ./waybar;
  home.file.".config/hypr/hyprlock.conf".source = ./hypr/hyprlock.conf;
  home.file.".config/hypr/hypridle.conf".source = ./hypr/hypridle.conf;
  home.file.".config/kitty".source = ./kitty;

  programs.wlogout = {
    enable = true;
    style = ./wlogout/style.css;
    layout = [
      {
        label = "lock";
        text = "Lock";
        keybind = "l";
        action = "pidof hyprlock >/dev/null || hyprlock";
      }
      {
        label = "logout";
        text = "Logout";
        keybind = "e";
        action = "hyprctl dispatch exit";
      }
      {
        label = "suspend";
        text = "Suspend";
        keybind = "s";
        action = "systemctl suspend";
      }
      {
        label = "hibernate";
        text = "Hibernate";
        keybind = "h";
        action = "systemctl hibernate";
      }
      {
        label = "shutdown";
        text = "Shutdown";
        keybind = "u";
        action = "systemctl poweroff";
      }
      {
        label = "reboot";
        text = "Reboot";
        keybind = "r";
        action = "systemctl reboot";
      }
    ];
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
