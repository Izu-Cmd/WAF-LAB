# Web Application Firewall (WAF) Lab

A local, containerized learning lab that places the OWASP ModSecurity Core Rule Set (CRS) in front of Damn Vulnerable Web Application (DVWA). Explore HTTP request filtering, alerting, anomaly scoring, false positives, and defensive validation.

> **Safety:** This lab intentionally includes a vulnerable web app. Keep it on your own machine, do not expose it to the public internet, and only test systems you own or are explicitly authorized to assess. The proxy is bound to `127.0.0.1`.

## Architecture

```mermaid
flowchart TD
    A[Local browser / test client] -->|127.0.0.1:8080| B[ModSecurity + OWASP CRS]
    B --> C[DVWA application]
    C --> D[MariaDB]
```

## Stack
- Docker Compose
- OWASP ModSecurity CRS with NGINX proxy
- DVWA
- MariaDB

## Requirements
- Docker Desktop or Docker Engine with Compose plugin
- 2 GB or more available memory recommended

## Start
From this directory:
```bash
docker compose up -d
```
Browse to **http://127.0.0.1:8080**. The DVWA initial setup page should appear through the WAF. Complete DVWA database setup on its setup page.

## Stop / reset
Stop without deleting data:
```bash
docker compose down
```
Reset containers and database volume (destructive):
```bash
docker compose down -v
```

## Lab workflow
1. Confirm the app is reachable through the proxy.
2. Set up DVWA and select its security level.
3. Explore DVWA modules with controlled test inputs.
4. Observe the WAF response when CRS rules flag a request.
5. Inspect container logs and correlate the event with the test.
6. Adjust CRS paranoia level or anomaly threshold only for experiments, and record the impact.
7. Repeat tests and document detections, false positives, and limitations.

## Logs
```bash
docker compose logs --follow waf
docker compose logs --follow dvwa
```

## Troubleshooting
- **Proxy not responding:** `docker compose ps` then `docker compose logs waf`.
- **DVWA database setup:** allow a short startup period, then revisit the setup page.
- **Port 8080 occupied:** change the host-side port in the `ports` entry (left side only), e.g. `127.0.0.1:8081:8080`, then use that port in your browser.
- **Pull/build issues:** confirm Docker is running and retry `docker compose pull`.

## Notes
This is a starter lab configuration, not a production deployment. It does not implement rate limiting as a dedicated policy, robust spoofed-header handling, or production hardening. Those are separate exercises. Do not treat the WAF as a substitute for secure application design, input validation, parameterized queries, or patching.

## Roadmap
- [ ] Capture baseline app requests and responses
- [ ] Document CRS detection events with screenshots
- [ ] Compare anomaly thresholds and paranoia levels
- [ ] Add a rate-limiting layer and measure behavior
- [ ] Add a small analysis/reporting workflow for WAF logs
- [ ] Document reverse-proxy header trust and spoofing pitfalls

## License
MIT. Components in containers remain subject to their respective licenses.
