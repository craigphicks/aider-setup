#!/bin/bash
#set -x
AKF=~/.anthropic-key
if [ ! -f $AKF ]; then
    read -sp "Enter your Anthropic token: " token && (echo $token > $AKF && chmod 600 $AKF)
fi
ls -al $AKF
