# Run from the project directory. This lab is intentionally local-only.
docker compose up -d
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host "Lab started. Browse to http://127.0.0.1:8080"
