#!/usr/bin/env bash
set -euo pipefail

source .venv/bin/activate
export HF_HUB_ENABLE_HF_TRANSFER=1

OUT_BASE="outputs"
RUN_NAME="random-small"
OUT_DIR="$OUT_BASE/qwen2p5-14b-$RUN_NAME"
LOG_DIR="$OUT_DIR/logs"
mkdir -p "$LOG_DIR"

START_EPOCH_UTC=$(date -u +%Y-%m-%dT%H:%M:%SZ)
START_TS=$(date +%s)

set +e
accelerate launch --config_file accelerate_config.yaml \
  train_qwen.py \
  --dataset dataset/aprocsa1944a-random-small.jsonl \
  --run_name "$RUN_NAME" \
  --no_4bit --bf16 \
  --max_steps 3000
EXIT_CODE=$?
set -e

END_EPOCH_UTC=$(date -u +%Y-%m-%dT%H:%M:%SZ)
END_TS=$(date +%s)
DURATION=$(( END_TS - START_TS ))

mkdir -p "$OUT_DIR"
cat > "$OUT_DIR/run_time.json" << JSON
{
  "dataset": "dataset/aprocsa1944a-random-small.jsonl",
  "run_name": "$RUN_NAME",
  "start_time_utc": "$START_EPOCH_UTC",
  "end_time_utc": "$END_EPOCH_UTC",
  "duration_seconds": $DURATION,
  "exit_code": $EXIT_CODE
}
JSON

exit $EXIT_CODE

