# Hermes-agent Setup Wizard
# コンテナを起動して初期設定を行います

if (!(Test-Path -Path ".\data")) {
    New-Item -ItemType Directory -Path ".\data"
}

Write-Host "Hermes-agentのセットアップを開始します..." -ForegroundColor Cyan
Write-Host "APIキーなどの設定を行ってください。完了後、Ctrl+Cで終了できます。" -ForegroundColor Yellow

docker-compose run --rm hermes-agent setup
