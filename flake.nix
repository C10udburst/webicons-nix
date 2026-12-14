{
  description = "Locally tracked webicons flake for reproducible desktop launchers";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forEachSupportedSystem = f: nixpkgs.lib.genAttrs supportedSystems (system: f system (import nixpkgs { inherit system; }));
    in {
      # Nixpkgs derivations: packages.<system>.<icon>
      packages = forEachSupportedSystem (system: pkgs: {
        "wealthfolio" = pkgs.runCommand "wealthfolio.png" {} "cp ${./icons/wealthfolio.png} $out";
        "immich" = pkgs.runCommand "immich.png" {} "cp ${./icons/immich.png} $out";
        "home-assistant" = pkgs.runCommand "home-assistant.png" {} "cp ${./icons/home-assistant.png} $out";
        "siyuan" = pkgs.runCommand "siyuan.png" {} "cp ${./icons/siyuan.png} $out";
        "drawio" = pkgs.runCommand "drawio.png" {} "cp ${./icons/drawio.png} $out";
        "karakeep" = pkgs.runCommand "karakeep.png" {} "cp ${./icons/karakeep.png} $out";
        "google-docs" = pkgs.runCommand "google-docs.png" {} "cp ${./icons/google-docs.png} $out";
        "google-sheets" = pkgs.runCommand "google-sheets.png" {} "cp ${./icons/google-sheets.png} $out";
        "google-slides" = pkgs.runCommand "google-slides.png" {} "cp ${./icons/google-slides.png} $out";
        "google-forms" = pkgs.runCommand "google-forms.png" {} "cp ${./icons/google-forms.png} $out";
        "gmail" = pkgs.runCommand "gmail.png" {} "cp ${./icons/gmail.png} $out";
        "google-calendar" = pkgs.runCommand "google-calendar.png" {} "cp ${./icons/google-calendar.png} $out";
        "whatsapp" = pkgs.runCommand "whatsapp.png" {} "cp ${./icons/whatsapp.png} $out";
        "telegram" = pkgs.runCommand "telegram.png" {} "cp ${./icons/telegram.png} $out";
        "open-webui" = pkgs.runCommand "open-webui.png" {} "cp ${./icons/open-webui.png} $out";
        "discord" = pkgs.runCommand "discord.png" {} "cp ${./icons/discord.png} $out";
        "messenger" = pkgs.runCommand "messenger.png" {} "cp ${./icons/messenger.png} $out";
        "youtube-music" = pkgs.runCommand "youtube-music.png" {} "cp ${./icons/youtube-music.png} $out";
        "spotify" = pkgs.runCommand "spotify.png" {} "cp ${./icons/spotify.png} $out";
        "fetlife" = pkgs.runCommand "fetlife.png" {} "cp ${./icons/fetlife.png} $out";
        "vscode" = pkgs.runCommand "vscode.png" {} "cp ${./icons/vscode.png} $out";
        "tailscale" = pkgs.runCommand "tailscale.png" {} "cp ${./icons/tailscale.png} $out";
        "gridfinity" = pkgs.runCommand "gridfinity.png" {} "cp ${./icons/gridfinity.png} $out";
        "xtb" = pkgs.runCommand "xtb.png" {} "cp ${./icons/xtb.png} $out";
        "outlook" = pkgs.runCommand "outlook.png" {} "cp ${./icons/outlook.png} $out";
        "teams" = pkgs.runCommand "teams.png" {} "cp ${./icons/teams.png} $out";
        "organizeer" = pkgs.runCommand "organizeer.png" {} "cp ${./icons/organizeer.png} $out";
        "pi-web" = pkgs.runCommand "pi-web.png" {} "cp ${./icons/pi-web.png} $out";
      });

      # Direct paths referencing flake repository files
      icons = {
        "wealthfolio" = ./icons/wealthfolio.png;
        "immich" = ./icons/immich.png;
        "home-assistant" = ./icons/home-assistant.png;
        "siyuan" = ./icons/siyuan.png;
        "drawio" = ./icons/drawio.png;
        "karakeep" = ./icons/karakeep.png;
        "google-docs" = ./icons/google-docs.png;
        "google-sheets" = ./icons/google-sheets.png;
        "google-slides" = ./icons/google-slides.png;
        "google-forms" = ./icons/google-forms.png;
        "gmail" = ./icons/gmail.png;
        "google-calendar" = ./icons/google-calendar.png;
        "whatsapp" = ./icons/whatsapp.png;
        "telegram" = ./icons/telegram.png;
        "open-webui" = ./icons/open-webui.png;
        "discord" = ./icons/discord.png;
        "messenger" = ./icons/messenger.png;
        "youtube-music" = ./icons/youtube-music.png;
        "spotify" = ./icons/spotify.png;
        "fetlife" = ./icons/fetlife.png;
        "vscode" = ./icons/vscode.png;
        "tailscale" = ./icons/tailscale.png;
        "gridfinity" = ./icons/gridfinity.png;
        "xtb" = ./icons/xtb.png;
        "outlook" = ./icons/outlook.png;
        "teams" = ./icons/teams.png;
        "organizeer" = ./icons/organizeer.png;
        "pi-web" = ./icons/pi-web.png;
      };
    };
}
