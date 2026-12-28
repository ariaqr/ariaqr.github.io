FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="AriaQR QR Print Checklist" \
      org.opencontainers.image.description="Self-hosted picture QR print checklist, size planner and decode-verification notes from AriaQR." \
      org.opencontainers.image.url="https://ariaqr.com" \
      org.opencontainers.image.source="https://github.com/ariaqr/ariaqr.github.io" \
      org.opencontainers.image.vendor="AriaQR"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
