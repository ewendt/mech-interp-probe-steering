#!/bin/bash
set -e

echo "Setting git identity..."
git config --global user.email "41587530+ewendt@users.noreply.github.com"
git config --global user.name "ewendt"

echo "Installing sprint dependencies..."
uv pip install -r requirements.txt

echo "Pre-downloading GPT-2 small..."
python -c "
from transformer_lens import HookedTransformer
model = HookedTransformer.from_pretrained('gpt2')
print('GPT-2 cached successfully')
"

echo "Setup complete."