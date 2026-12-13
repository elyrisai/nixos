{ config, pkgs, ... }:

{
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;

    profiles.default = {
      enableUpdateCheck = false;
      enableExtensionUpdateCheck = false;

      # Essential C/C++ Extensions
      extensions = with pkgs.vscode-extensions; [
        # Language Server
        llvm-vs-code-extensions.vscode-clangd

        # Debugging
        vadimcn.vscode-lldb

        # Build System Support
        ms-vscode.cmake-tools
        twxs.cmake

        # Utility
        # ms-vscode.cpptools
        vscodevim.vim # Vim keybindings
        mkhl.direnv # Auto-load nix-shell environment
        xaver.clang-format # Code formatting
      ];

      userSettings = {
        # --- Font Configuration ---
        "editor.fontFamily" = "'JetBrainsMono Nerd Font', 'FiraCode Nerd Font', monospace";
        "editor.fontLigatures" = true;
        "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font', monospace";
        "keyboard.dispatch" = "keyCode";

        # Disable MS IntelliSense in favor of clangd
        "C_Cpp.intelliSenseEngine" = "disabled";
        "C_Cpp.errorSquiggles" = "disabled";
        "C_Cpp.autocomplete" = "disabled";

        # Enable Clangd
        "clangd.path" = "${pkgs.clang-tools}/bin/clangd";
        "clangd.arguments" = [
          "--header-insertion=never"
          "--completion-style=detailed"
          "--background-index"
        ];

        "lldb.library" = "${pkgs.lldb}/lib/liblldb.so";

        "cmake.configureOnOpen" = true;
        "cmake.buildDirectory" = "\${workspaceFolder}/build";

        "telemetry.telemetryLevel" = "off";
        "extensions.ignoreRecommendations" = true;
        "workbench.startupEditor" = "none";
        "workbench.statusBar.visible" = false;
        "editor.minimap.enabled" = false;
        "workbench.welcomePage.enabled" = false;
        "workbench.tips.enabled" = false;
        "breadcrumbs.enabled" = false;
        "editor.folding" = false;
        "editor.lineNumbers" = "relative";
        "workbench.iconTheme" = "material-icon-theme";

        # Vim Integration
        "vim.useSystemClipboard" = true;
        "vim.useCtrlKeys" = true;
        "vim.leader" = "<Space>";
        "vim.handleKeys" = {
          "<C-a>" = false;
          "<C-f>" = false;
        };
        "vim.normalModeKeyBindingsNonRecursive" = [
          {
            "key" = "<leader>w";
            "commands" = [ { "command" = "workbench.action.files.save"; } ];
          }
          {
            "key" = "<leader>q";
            "commands" = [ { "command" = "workbench.action.quit"; } ];
          }
        ];
      };
    };
  };
}
