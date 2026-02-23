#!/usr/bin/env bash
set -euo pipefail

source .venv/bin/activate
export HF_HUB_ENABLE_HF_TRANSFER=1

accelerate launch --config_file accelerate_config.yaml \
  train_qwen.py \
  --dataset dataset/aprocsa1944a-exhausive-small.jsonl \
  --run_name exhausive-small-v2 \
  --no_4bit --bf16 \
  --max_steps 3000

