{ lib, ... }:

let
  llamaCppUrl = "http://100.87.111.64:8080/v1";
  modelId     = "qwen4-35b-a3b";
in
{
  environment.etc."qwen-code/settings.json".text = builtins.toJSON {
    modelProviders = {
      openai = [
        {
          id = modelId;
          name = "Qwen4 35B A3B (llama.cpp)";
          baseUrl = llamaCppUrl;
          envKey = "LOCAL_API_KEY";
          wireApi = "chat-completions";
          generationConfig = { contextWindowSize = 131072; };
        }
      ];
    };
    env = { LOCAL_API_KEY = "not-needed"; };
    security = { auth = { selectedType = "openai"; }; };
    model = {
      name = modelId;
      baseUrl = llamaCppUrl;
    };
  };
}