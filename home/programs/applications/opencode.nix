{ config, ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      share = "disabled";
      shell = "bash";
      providers = {
        "ollama-gpu" = {
          package = "aisdk:@ai-sdk/openai-compatible";
          settings.baseURL = "https://ollama-gpu.example.org/v1";
          models.qwen38 = {
            modelID = "qwen3.8:27b";
            name = "Qwen3.8 (GPU)";
            capabilities.tools = true;
            limit = {
              context = 256000;
              output = 25600;
            };
            variants = [
              {
                id = "none";
                settings.reasoningEffort = "none";
              }
              {
                id = "low";
                settings.reasoningEffort = "low";
              }
              {
                id = "medium";
                settings.reasoningEffort = "medium";
              }
              {
                id = "xhigh";
                settings.reasoningEffort = "xhigh";
              }
            ];
          };
        };
      };
    };
  };
}
