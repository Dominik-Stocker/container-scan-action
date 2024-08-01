#!/bin/bash
set -euo pipefail

IMAGE="${INPUT_IMAGE}"
SEVERITY="${INPUT_SEVERITY:-CRITICAL,HIGH}"
SCANNER="${INPUT_SCANNER:-trivy}"
FAIL_ON_VULN="${INPUT_FAIL_ON_VULN:-true}"
FORMAT="${INPUT_OUTPUT_FORMAT:-table}"
VULN_COUNT=0

install_trivy() {
  if ! command -v trivy &>/dev/null; then
    echo "Installing Trivy..."
    curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin
  fi
}

install_grype() {
  if ! command -v grype &>/dev/null; then
    echo "Installing Grype..."
    curl -sSfL https://raw.githubusercontent.com/anchore/grype/main/install.sh | sh -s -- -b /usr/local/bin
  fi
}

run_trivy() {
  echo "=== Trivy Scan ==="
  install_trivy
  local trivy_format="table"
  [[ "$FORMAT" == "json" ]] && trivy_format="json"
  [[ "$FORMAT" == "sarif" ]] && trivy_format="sarif"

  trivy image --severity "$SEVERITY" --format "$trivy_format" "$IMAGE" || true
}

run_grype() {
  echo "=== Grype Scan ==="
  install_grype
  grype "$IMAGE" --fail-on high || true
}

case "$SCANNER" in
  trivy) run_trivy ;;
  grype) run_grype ;;
  both) run_trivy; run_grype ;;
  *) echo "Unknown scanner: $SCANNER"; exit 1 ;;
esac

echo "vuln-count=$VULN_COUNT" >> "$GITHUB_OUTPUT"
