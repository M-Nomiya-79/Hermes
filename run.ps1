# Hermes-agent Run
# Gatewayモードでエージェントをバックグラウンド実行します

if (!(Test-Path -Path ".\data")) {
    Write-Error ".\data ディレクトリが見つかりません。まず setup.ps1 を実行してください。"
    exit 1
}

Write-Host "Hermes-agentをGatewayモードで起動します..." -ForegroundColor Cyan
docker-compose up -d

Write-Host "Gatewayが起動しました。ポート 8642 でリッスンしています。" -ForegroundColor Green
Write-Host "ログを確認するには: docker-compose logs -f" -ForegroundColor White
