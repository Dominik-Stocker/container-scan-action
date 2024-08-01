# container-scan-action

GitHub Action for scanning container images for vulnerabilities using Trivy and Grype.

## Usage

```yaml
- uses: Dominik-Stocker/container-scan-action@v1
  with:
    image: myapp:latest
    severity: CRITICAL,HIGH
    scanner: trivy
```

## Inputs

| Input | Description | Default |
|-------|-------------|--------|
| `image` | Container image to scan | required |
| `severity` | Minimum severity to report | `CRITICAL,HIGH` |
| `scanner` | Scanner to use (`trivy`, `grype`, `both`) | `trivy` |
| `fail-on-vuln` | Fail if vulnerabilities found | `true` |
| `output-format` | Output format (`table`, `json`, `sarif`) | `table` |

## License

MIT
