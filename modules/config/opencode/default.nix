{ pkgs, ... }:

{
  programs.opencode = {
    enable = true;

    settings = {
      model = "llamacpp/Qwen3.6 35B A3B";

      providers.llamacpp = {
        name = "llama.cpp";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://100.87.111.64:8080/v1";

        models."Qwen3.6 35B A3B" = {
          name = "Qwen3.6 35B A3B";
          modelID = "/local_ai/qwen3.6/Qwen3.6-35B-A3B-UD-Q8_K_XL.gguf";
          capabilities.tools = true;
          limit = {
            context = 65536;
            output = 16384;
          };
        };
      };

      providers.strata = {
        name = "strata";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://127.0.0.1:18500/v1";

        models."Qwen3.8 Flash-Next" = {
          name = "Qwen3.8 Flash-Next";
          modelID = "/local_ai/qwen3.8-Flash-Next/Qwen3.8-Flash-Next-UD-IQ4_XS-00001-of-00004.gguf";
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