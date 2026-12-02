{ pkgs, ... }:

{
  programs.zed-editor = {
    enable = true;

    mutableUserSettings = true;

    extensions = [ "csharp" ];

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

        CSharp = {
          language_servers = [ "roslyn" ];
        };
      };

      lsp.roslyn.binary = {
        path = "${pkgs.roslyn-ls}/bin/Microsoft.CodeAnalysis.LanguageServer";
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
