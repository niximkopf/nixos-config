{ pkgs, lib, ... }:

let
  # Width (in characters) for image logos; aspect ratio is preserved.
  # Cells are ~2x taller than wide: a 16:9 GIF at width 24 is ~27 rows tall.
  #logoWidth = 24;

  # Cycles through logos in ~/.config/fastfetch/ascii/ in alphabetical
  # order on every invocation, remembering position in a state file.
  fastfetchRandomLogo = pkgs.writeShellScriptBin "fastfetch" ''
    ascii_dir="$HOME/.config/fastfetch/ascii"
    state_file="$HOME/.cache/fastfetch-logo-index"
    mkdir -p "$(dirname "$state_file")"

    mapfile -t logos < <(${pkgs.findutils}/bin/find -L "$ascii_dir" -type f | ${pkgs.coreutils}/bin/sort)
    count=''${#logos[@]}

    if [ -f "$state_file" ]; then
      idx=$(${pkgs.coreutils}/bin/cat "$state_file")
    else
      idx=-1
    fi
    idx=$(( (idx + 1) % count ))
    echo "$idx" > "$state_file"

    logo="''${logos[$idx]}"
    # Image files are displayed via the kitty graphics protocol; GIFs animate.
    case "$logo" in
      *.gif|*.GIF|*.png|*.PNG|*.jpg|*.JPG|*.jpeg|*.JPEG|*.webp|*.WEBP)
        exec ${pkgs.fastfetch}/bin/fastfetch --logo "$logo" --logo-type kitty --logo-animation-frame 0 --logo-print-remaining true "$@"
        ;;
      *)
        exec ${pkgs.fastfetch}/bin/fastfetch --logo "$logo" "$@"
        ;;
    esac
  '';
in
{
  home.packages = [ fastfetchRandomLogo ];

  xdg.configFile = {
    "fastfetch/config.jsonc".source = ./config.jsonc;
    "fastfetch/ascii".source = ../../../assets/gifs;
  };
}