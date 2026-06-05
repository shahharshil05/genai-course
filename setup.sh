#!/bin/bash
echo "Creating virtual environment..."
python3 -m venv genai_env

echo "Activating virtual environment..."
source genai_env/bin/activate

echo "Upgrading pip..."
pip install --upgrade pip

echo "Installing course packages..."
pip install torch transformers datasets numpy pandas \
    matplotlib seaborn scikit-learn jupyter \
    notebook jupyterlab tiktoken

echo "Saving requirements..."
pip freeze > requirements.txt

echo "Setup complete! Activate with: source genai_env/bin/activate
"