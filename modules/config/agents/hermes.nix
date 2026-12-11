{ inputs, pkgs, ... }:

{
  imports = [ inputs.hermes-agent.homeManagerModules.default ];

  programs.hermes-agent = {
    enable = true;
    desktop.enable = true;
  };

  services.hermes-agent = {
    enable = true;
    gateway.enable = true;
    extraPackages = [ pkgs.curl pkgs.jq ];
    settings = {
      model = {
        base_url = "http://127.0.0.1:8080/v1";
        default = "qwen4-35b-a3b";
      };
      tts = {
        provider = "speechcpp";
        providers.speechcpp = {
          type = "command";
          command = ''jq -n --rawfile t {input_path} '{model: "{model}", voice: "{voice}", input: $t, response_format: "wav"}' | curl -sS --fail-with-body -X POST http://127.0.0.1:8880/v1/audio/speech -H 'Content-Type: application/json' -d @- --output {output_path}'';
          output_format = "wav";
          voice = "ono_anna";
          model = "Qwen3-TTS-12Hz-0.6B-CustomVoice";
        };
      };
    };
  };
}