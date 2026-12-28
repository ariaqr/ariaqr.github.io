[![AriaQR](https://github.com/ariaqr.png?size=96)](https://ariaqr.com)

# AriaQR QR Print Checklist

[![Docker Pulls](https://img.shields.io/docker/pulls/ariaqr/qr-print-checklist)](https://hub.docker.com/r/ariaqr/qr-print-checklist) [![Docker Image Size](https://img.shields.io/docker/image-size/ariaqr/qr-print-checklist/latest)](https://hub.docker.com/r/ariaqr/qr-print-checklist) [![Docker Image Version](https://img.shields.io/docker/v/ariaqr/qr-print-checklist?sort=semver)](https://hub.docker.com/r/ariaqr/qr-print-checklist/tags)

A small, self-hosted static site from [AriaQR](https://ariaqr.com) for people printing picture QR codes: a pre-flight print checklist, a QR size planner, and decode-verification notes. It serves the same checklist published at [ariaqr.github.io](https://ariaqr.github.io/) — no accounts, no tracking, no data collection.

## Quick start

```bash
docker run --rm -p 8080:80 ariaqr/qr-print-checklist:latest
```

Then open <http://localhost:8080>.

## What's inside

- **Pre-flight print checklist** — quiet zone, contrast, resolution, paper and finish checks before a print run.
- **QR size planner** — recommended printed size from module count and intended scan distance.
- **Decode verification** — how to test the exact final artwork file, not a preview, before sending it to press.
- **Error correction, explained** — why picture QR codes need high error correction, and what it costs in module density.

## About AriaQR

[AriaQR](https://ariaqr.com) turns images into scannable picture QR codes — QR codes where your photo, logo or artwork shows through the code itself. Create one at [ariaqr.com](https://ariaqr.com), then use this checklist before printing it.

## Source

Dockerfile and page source: <https://github.com/ariaqr/ariaqr.github.io>

Built on `nginx:1.27-alpine`; the image only adds the checklist page and OCI labels, and includes a health check.
