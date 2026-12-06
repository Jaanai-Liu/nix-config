{
  pkgs,
  config,
  ...
}:
# processing audio/video
{
  home.packages = with pkgs; [
    # audio control
    pavucontrol
    playerctl
    pulsemixer

    # ffmpeg-full
    ffmpeg

    # images
    imv # Simple image viewer
    vimiv-qt # A better vim-like image viewer
    viu # Terminal image viewer with native support for iTerm and Kitty
    imagemagick
    graphviz

    gimp # ps in linux
    krita

    # video/audio tools
    libva-utils
    vdpauinfo
    vulkan-tools
    mesa-demos

    darktable # pr in linux
    rawtherapee

    blender

    # lx-music-desktop

    # video
    kdePackages.kdenlive
    vlc

    # fonts
    noto-fonts-cjk-sans

    # kuake-cli
    nur.repos.xddxdd.kuake-cli

    iloader
  ];

  # config kuake cookie
  programs.zsh.initContent = ''
    if [ -f "/run/agenix/kuake-cookie.env" ]; then
      source /run/agenix/kuake-cookie.env
    fi
  '';

  programs = {
    # live streaming
    obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        # screen capture
        wlrobs
        # obs-ndi
        obs-vaapi
        # obs-nvfbc
        obs-teleport
        # obs-hyperion
        # droidcam-obs
        # obs-vkcapture
        # obs-gstreamer
        # obs-3d-effect
        # input-overlay
        # obs-multi-rtmp
        # obs-source-clone
        # obs-shaderfilter
        obs-source-record
        # obs-livesplit-one
        # looking-glass-obs
        # obs-vintage-filter
        # obs-command-source
        # obs-move-transition
        # obs-backgroundremoval
        # advanced-scene-switcher
        # obs-pipewire-audio-capture
      ];
    };
  };

  programs = {
    mpv = {
      enable = true;
      defaultProfiles = [ "gpu-hq" ];
      scripts = with pkgs.mpvScripts; [
        mpris
        encode
        mpv-cheatsheet-ng
        uosc
        thumbfast
      ];
      config = {
        osd-bar = "no";
        border = "no";

        save-position-on-quit = true;
        watch-later-directory = "~/.cache/mpv/watch_later";

        # subtitle
        slang = "zh,chi,zho,zh-Hans,zh-Hant,zh-CN,zh-TW,eng,en";
        sub-auto = "fuzzy";
        sub-font = "Noto Sans CJK SC";
        # sub-font-size = 45;
        # sub-ass-override = "force";

        # audio
        # alang = "jpn,chi,zho,zh,eng,en";
      };
      bindings = {
        space = "cycle pause; script-binding uosc/flash-pause-indicator";
        right = "seek 5; script-binding uosc/flash-timeline";
        left = "seek -5; script-binding uosc/flash-timeline";
        "shift+right" = "seek 30; script-binding uosc/flash-timeline";
        "shift+left" = "seek -30; script-binding uosc/flash-timeline";
        m = "no-osd cycle mute; script-binding uosc/flash-volume";
        up = "no-osd add volume 10; script-binding uosc/flash-volume";
        down = "no-osd add volume -10; script-binding uosc/flash-volume";
        "[" = "no-osd add speed -0.1; script-binding uosc/flash-speed";
        "]" = "no-osd add speed 0.1; script-binding uosc/flash-speed";
        "\\" = "no-osd set speed 1; script-binding uosc/flash-speed";
        ">" = "script-binding uosc/next; script-message-to uosc flash-elements top_bar,timeline";
        "<" = "script-binding uosc/prev; script-message-to uosc flash-elements top_bar,timeline";
      };
    };
  };

  services.playerctld.enable = true;
  services.mpris-proxy.enable = true;

  # home.packages = [ pkgs.vlc ];
  home.file.".config/vlc/vlcrc".text = ''
    qt-privacy-ask=0
    # network
    metadata-network-access=1

    # remember play position 0 = never, 1 = ask, 2 = alwsays
    qt-continue=2

    [core]
    sub-language=chi,zh,zh-cn,chs,sc
    # audio-language=chi,zh,zh-cn,chs,sc

    # subtitle
    sub-autodetect-file=1
    sub-autodetect-fuzzy=1
  '';
}
