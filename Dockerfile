FROM vllm/vllm-openai:v0.28.0-x86_64-cu129

ENV VLLM_ENABLE_CUDA_COMPATIBILITY=1
ENV MODEL_NAME=AEON-7/Qwen3.6-27B-AEON-Ultimate-Uncensored-BF16
ENV MAX_MODEL_LEN=131072

ENTRYPOINT ["/bin/sh", "-c", "vllm serve ${MODEL_NAME} --host 0.0.0.0 --port ${PORT:-8000} --dtype bfloat16 --max-model-len ${MAX_MODEL_LEN} --gpu-memory-utilization 0.92 --language-model-only --reasoning-parser qwen3 --enable-auto-tool-choice --tool-call-parser qwen3_coder"]
