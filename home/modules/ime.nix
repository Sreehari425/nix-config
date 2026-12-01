{ pkgs, lib, ... }:

{
  home.packages = [ ];

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
        qt6Packages.fcitx5-chinese-addons
        fcitx5-m17n
      ];
    };
  };

  home.sessionVariables = {
    XMODIFIERS = "@im=fcitx";
    INPUT_METHOD = "fcitx";
    SDL_IM_MODULE = "fcitx";
    GTK_IM_MODULE = lib.mkForce "";
    QT_IM_MODULE = lib.mkForce "";

  };

  xdg.configFile."fcitx5".source = ../configs/fcitx5;
}
