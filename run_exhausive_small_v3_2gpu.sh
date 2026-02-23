#!/usr/bin/env bash
set -euo pipefail
accelerate launch --config_file accelerate_config.yaml \
  train_qwen.py \
  --dataset dataset/aprocsa1944a-exhausive-small.jsonl \
  --run_name exhausive-small-v3 \
  --no_4bit --bf16 \
  --max_steps 300 \
  --learning_rate 5e-5 \
  --save_steps 100 \
  --logging_steps 10 \
  --report_to tensorboard \
  --ignore_text_field
