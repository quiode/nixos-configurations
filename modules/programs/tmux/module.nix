# tmux: sessions keep running after ssh disconnects.
#   tmux new -s work    start session "work"
#   tmux a -t work      reattach (tmux ls lists sessions)
#
# Shortcuts: press Ctrl+b (the prefix), release, then the key.
#   d detach   c new window   1..9 switch window   | / - split
#   h/j/k/l move pane   z zoom   x close pane   [ scroll (q quits)
{
  lib,
  config,
  ...
}: let
  inherit (lib) genAttrs;
  inherit (lib.types) listOf str;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.modules) mkIf;
  cfg = config.modules.programs.tmux;
in {
  options.modules.programs.tmux.enable = mkEnableOption "Enable tmux";
  options.modules.programs.tmux.users = mkOption {
    example = "[quio, domina, ...]";
    description = "The user for which a home manager configuration should be created.";
    type = listOf str;
  };

  config = mkIf cfg.enable {
    home-manager.users = genAttrs cfg.users (username: {
      programs.tmux = {
        enable = true;

        terminal = "tmux-256color";
        mouse = true;
        clock24 = true;
        baseIndex = 1;
        escapeTime = 0; # no delay after pressing escape (important for neovim)
        historyLimit = 50000;
        keyMode = "vi";

        extraConfig = ''
          set -g renumber-windows on

          # splits and new windows keep the current path
          bind | split-window -h -c "#{pane_current_path}"
          bind - split-window -v -c "#{pane_current_path}"
          bind c new-window -c "#{pane_current_path}"

          # vim-like pane navigation
          bind h select-pane -L
          bind j select-pane -D
          bind k select-pane -U
          bind l select-pane -R
        '';
      };
    });
  };
}
