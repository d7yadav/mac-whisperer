#!/bin/bash
echo "$(dirname "$0")"
source venv/bin/activate
# Use multilingual model with English language for Indian accent support
python whisper-dictation.py -l en
