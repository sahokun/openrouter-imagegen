#!/bin/sh

# OpenRouter の画像生成 API を呼び、応答の JSON と画像をカレントディレクトリに保存する。
# 引数をまとめて 1 つのプロンプトにする。モデルは sourceful/riverflow-v2-pro。
#
# APIキーは環境変数 OPENROUTER_API_KEY から読む。未設定ならエラーで終了する
API_KEY="${OPENROUTER_API_KEY:?Error: OPENROUTER_API_KEY is not set}"

if [ -z "$1" ]; then
  echo "Usage: $0 \"your prompt here\""
  exit 1
fi

PROMPT="$*"
TIMESTAMP=$(date +"%Y%m%d%H%M%S")

for MODEL in \
  "sourceful/riverflow-v2-pro"
do
  MODEL_SAFE=$(echo "$MODEL" | sed 's|/|-|g')
  JSON_FILE="${MODEL_SAFE}_${TIMESTAMP}.json"
  IMG_FILE="${MODEL_SAFE}_${TIMESTAMP}.webp"

  echo ">>> Generating: $MODEL"

  BODY=$(jq -n \
    --arg model "$MODEL" \
    --arg prompt "$PROMPT" \
    '{
      model: $model,
      prompt: $prompt
    }')

  curl --progress-bar https://openrouter.ai/api/v1/images \
    -H "Authorization: Bearer $API_KEY" \
    -H "Content-Type: application/json" \
    -d "$BODY" \
    --output "$JSON_FILE"

  echo "    Saved: $JSON_FILE"

  if jq -e '.data[0].b64_json' "$JSON_FILE" > /dev/null 2>&1; then
    jq -r '.data[0].b64_json' "$JSON_FILE" | base64 -d > "$IMG_FILE"
    echo "    Saved: $IMG_FILE"
  else
    echo "    Error: $(jq -r '.error.message // "unknown error"' "$JSON_FILE")"
  fi
done

echo "Done!"

