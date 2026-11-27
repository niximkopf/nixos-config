{ ... }:
{
  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;

    /*hermesHomeFiles = {
      "SOUL.md" = ./SOUL.md;
      "memories/USER.md" = ./USER.md;
      "memories/MEMORY.md" = ./MEMORY.md;
    };*/

    settings = {
      model = {
        default = "qwen";
        provider = "custom";
        base_url = "http://127.0.0.1:8080/v1";
      };

      tts = {
        provider = "piper";
        piper = {
          voice = "/local_ai/voice/en_US-hifi_tts_92-medium";
        };
      };

      stt = {
        provider = "whispercpp";
        language = "de";
        providers = {
          whispercpp = {
            type = "command";
            command = "whisper-cli -m /var/lib/whisper/ggml-small.bin -l de -nt -f {input}";
          };
        };
      };
    };
  };
}