#!/bin/bash

# Accept input as arguments instead of stdin
input="$*"
if [ -z "$input" ]; then
    echo "Usage: $0 'code to complete'" >&2
    exit 1
fi

# input=$(cat)
# if [ -z "$input" ]; then
#     echo "Usage: echo 'code to complete' | $0" >&2
#     exit 1
# fi

echo "sending: $input"


ANTHROPIC_API_KEY=$(cat ~/.anthropic-key)

# Build the entire JSON payload with jq for proper escaping
payload=$(jq -n \
  --arg content "Complete this code and return only the completed code: $input" \
  '{
    "model": "claude-3-5-sonnet-20241022",
    "max_tokens": 300,
    "messages": [{"role": "user", "content": $content}]
  }')

curl -s -X POST https://api.anthropic.com/v1/messages \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d "$payload" | jq -r '.content[0].text'