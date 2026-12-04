FROM ghcr.io/open-webui/open-webui:ollama
ENV MODEL=huihui_ai/qwen3.5-abliterated:27b
ENV WEBUI_AUTH=False
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
CMD ["bash", "/entrypoint.sh"]
