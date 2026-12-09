{ pkgs, ... }:

{
  programs.opencode = {
    enable = true;

    settings = {
      model = "llamacpp/qwn4";

      providers.llamacpp = {
        name = "llama.cpp";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://100.87.111.64:8080/v1";

        models."qwen4" = {
          name = "qwen4";
          modelID = "/local_ai/qwen4-35b-a3b/Qwen4-35B-A3B-Q8_0-00001-of-00002.gguf";
          capabilities.tools = true;
          limit = {
            context = 131072;
            output = 16384;
          };
        };
      };

      providers.strata = {
        name = "strata";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://100.87.111.64:18500/v1";

        models."flagship" = {
          name = "flagship";
          modelID = "/local_ai/";
          capabilities.tools = true;
          limit = {
            context = 131072;
            output = 16384;
          };
        };
      };
    };
  };
}
