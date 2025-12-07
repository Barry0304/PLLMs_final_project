python -m vllm.entrypoints.openai.api_server \
  --model ./models/qwen_baseline \
  --served-model-name qwen_prompt1 \
  --host 127.0.0.1 \
  --port 8000 \
  --dtype auto \
  --api-key token-abc123 \
  --chat-template ./models/qwen_baseline/chat_template_prompt1.jinja
#   --chat-template ./templates/chat_template_prompt2.jinja
#   --chat-template ./templates/chat_template_prompt3.jinja
