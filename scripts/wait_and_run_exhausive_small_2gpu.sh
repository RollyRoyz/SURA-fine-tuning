#!/usr/bin/env bash
set -euo pipefail

source .venv/bin/activate
export HF_HUB_ENABLE_HF_TRANSFER=1

THRESHOLD_MB=2000   # consider a GPU free if <= 2GB used
POLL_SECS=30

echo "[waiter] Waiting for both GPUs (0,1) to be <= ${THRESHOLD_MB} MiB used..."

is_free() {
  local id=$1
  local used
  used=$(nvidia-smi --query-gpu=memory.used --format=csv,noheader,nounits -i "$id" | tr -d ' ')
  if [ -z "$used" ]; then
    return 1
  fi
  if [ "$used" -le "$THRESHOLD_MB" ]; then
    return 0
  else
    return 1
  fi
}

while true; do
  if is_free 0 && is_free 1; then
    echo "[waiter] Both GPUs look free. Launching 2-GPU training..."
    break
  fi
  ts=$(date '+%Y-%m-%d %H:%M:%S')
  echo "[waiter] ${ts} still busy:"
  nvidia-smi | sed -n '1,30p'
  sleep "$POLL_SECS"
done

accelerate launch --config_file accelerate_config.yaml \
  train_qwen.py \
  --dataset dataset/aprocsa1944a-exhausive-small.jsonl \
  --run_name exhausive-small \
  --no_4bit --bf16 \
  --max_steps 3000

