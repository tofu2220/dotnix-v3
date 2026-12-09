{ pkgs, lib, ... }:

{
  programs.zed-editor = {
    enable = true;
    extensions = [ "csharp" ];

    mutableUserSettings = true;

    userSettings = {
      theme = "One Light";
      base_keymap = "VSCode";
      show_edit_predictions = false;

      languages = {
        Nix = {
          language_servers = [
            "nixd"
            "!nil"
          ];
        };
      };

      lsp."package-version-server".binary.path =
        "${pkgs.package-version-server}/bin/package-version-server";

      lsp.roslyn.binary = {
        path = lib.getExe pkgs.roslyn-ls;
        arguments = [
          "--stdio"
          "--autoLoadProjects"
        ];
      };

      agent_ui_font_family = "Noto Sans";

      terminal = {
        font_family = "JetBrainsMono Nerd Font";
      };

      telemetry = {
        diagnostics = false;
        metrics = false;
        anthropic_retention = false;
      };
    };
  };
}
