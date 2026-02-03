# -------------------------------------------------
# Ollama officiel – la façon la plus simple
# -------------------------------------------------
FROM ollama/ollama:latest

# Expose le port d’Ollama (Render fera le mapping HTTPS automatiquement)
EXPOSE 11434

# (Optionnel) Pull du modèle au moment du build
# Remplacez par le modèle que vous voulez
RUN ollama pull llama3.2:1b

# Le conteneur démarre déjà le serveur Ollama (entrypoint intégré)
# Aucun CMD supplémentaire nécessaire
