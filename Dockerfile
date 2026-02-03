# -------------------------------------------------
# Dockerfile officiel pour déployer Ollama sur Render
# -------------------------------------------------
FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    gnupg \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Ollama (official script)
RUN curl -fsSL https://ollama.com/install.sh | sh

# (Optionnel) Pull le modèle que vous utiliserez.
# Example: llama3.2 1 B – vous pouvez changer le modèle plus tard.
RUN ollama pull llama3.2:1b

# Expose the port Ollama listens on
EXPOSE 11434

# Run Ollama server
CMD ["ollama","serve"]
