#!/bin/bash
set -x
AKF=~/.anthropic-key
if [ ! -f $AKF ]; then
    read -sp "Enter your Anthropic token: " token && (echo $token > $AKF && chmod 600 $AKF)
fi

# cat << EOF > /workspace/airder-setup/.aider.model.settings.yml
# claude-sonnet-4-20250514:
#   extra_params:
#     # This might allow custom system message additions
#     # system_message_suffix: "Always explain your reasoning step by step before making changes"
# EOF

# cat << EOF > /workspace/aider-setup/.aider.startup.txt
# /help
# Always explain your reasoning step by step before making changes. Do not coomit change, only stage them.
# EOF

#--load /workspace/aider-setup/.aider.startup.txt \


aider \
--anthropic-api-key $(cat $AKF) \
--model claude-sonnet-4-20250514 \
--map-tokens 0 \
--llm-history-file .llm-history-file.txt \
--chat-history-file .aider.chat.history.md \
--input-history-file .aider.input.history \
--restore-chat-history \
--no-gitignore \
--no-auto-commits \
--no-watch-files \
--multiline \
--chat-mode ask


