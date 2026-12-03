{ config, lib, pkgs, ... }:

let
  cfg = config.services.speech;

  speech = pkgs.stdenv.mkDerivation {
    pname = "speech-cpp";
    version = "0.11.3";

    src = pkgs.fetchFromGitHub {
      owner = "nyosegawa";
      repo = "speech.cpp";
      rev = "v0.11.3";
      fetchSubmodules = true;
      hash = "sha256-42pF5++MsAC/zn3obsj9WscQUojWfs6ZydzqVZYqc94=";
    };

    nativeBuildInputs = [ pkgs.cmake pkgs.pkg-config pkgs.shaderc ];
    buildInputs = [ pkgs.vulkan-headers pkgs.vulkan-loader ];

    cmakeFlags = [
      "-DGGML_VULKAN=ON"
    ];

    installPhase = ''
      runHook preInstall
      install -Dm755 speech $out/bin/speech
      install -Dm755 libspeech.so $out/lib/libspeech.so   # GERATEN: Pfad prüfen
      runHook postInstall
    '';
  };
in
{
  options.services.speech = {
    enable = lib.mkEnableOption "speech.cpp Server";
    port = lib.mkOption { type = lib.types.port; default = 8880; };
    model = lib.mkOption {
      type = lib.types.str;
      description = ".gguf";
    };
  };

  config = lib.mkIf cfg.enable {
    hardware.graphics.enable = true;
    
    systemd.services.speech = {
      description = "speech.cpp OpenAI-kompatibler Server";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      wantedBy = lib.mkForce [ ];
      restartIfChanged = false;

      path = [ pkgs.curl ];

      environment = {
        HOME = "/var/lib/speech-cpp";
        XDG_CACHE_HOME = "/var/lib/speech-cpp/cache";
      };

      serviceConfig = {
        ExecStart = "${speech}/bin/speech serve ${cfg.model} --port ${toString cfg.port}";
        DynamicUser = true;
        StateDirectory = "speech-cpp";
        SupplementaryGroups = [ "video" "render" ];
        Restart = "on-failure";
      };
    };
  };
}