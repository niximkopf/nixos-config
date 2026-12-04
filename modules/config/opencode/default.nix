{ pkgs, ... }:

{
  programs.opencode = {
    enable = true;

    settings = {
      model = "llamacpp/flint";

      providers.llamacpp = {
        name = "llama.cpp";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://100.87.111.64:8080/v1";

        models."flint" = {
          name = "flint";
          modelID = "file:///local_ai/flint/flint-Q8_0.gguf";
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
