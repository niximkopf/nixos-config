{ pkgs, ... }:

{
  programs.opencode = {
    enable = true;

    settings = {
      model = "llamacpp/qwen3.6-35b";

      providers.llamacpp = {
        name = "llama.cpp (lokal)";
        package = "@opencode/ai/providers/openai-compatible";
        settings.baseURL = "http://127.0.0.1:8080/v1";

        models."qwen3.6-35b" = {
          name = "Qwen3.6 35B (Q8_K_XL)";
          modelID = "/local_ai/qwen3.6/Qwen3.6-35B-A3B-UD-Q8_K_XL.gguf";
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