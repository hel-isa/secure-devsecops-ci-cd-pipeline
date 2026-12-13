#!/usr/bin/env bash
set -euo pipefail

mkdir -p sbom
echo "[*] Python SBOM (CycloneDX)..."
# cyclonedx-bom is pinned in app/requirements-dev.txt
cyclonedx-py requirements app/requirements.txt --output-format JSON --outfile sbom/python.cdx.json

echo "[*] Done: sbom/python.cdx.json"
