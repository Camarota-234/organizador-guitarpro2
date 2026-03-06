# ==============================================================================
# mover_arquivos.ps1
# Monitora pastas e move arquivos automaticamente para um destino configurado.
# ==============================================================================

# ------------------------------------------------------------------------------
# CONFIGURAÇÃO — edite esta seção de acordo com suas preferências
# ------------------------------------------------------------------------------

# Pasta de destino onde os arquivos serão movidos
# Exemplo: "$env:USERPROFILE\OneDrive\Documentos\MinhaMusica"
$destino = "$env:USERPROFILE\CAMINHO\PARA\SUA\PASTA\DESTINO"

# Extensões de arquivo que serão monitoradas
# Adicione ou remova extensões conforme necessário
$extensoes = @(".gp", ".gpx", ".gp3", ".gp4", ".gp5")

# Pastas que serão monitoradas
# Por padrão, monitora Downloads e Desktop do usuário atual
$pastas = @(
    "$env:USERPROFILE\Downloads",
    "$env:USERPROFILE\Desktop"
)

# Tempo de espera (em segundos) antes de mover o arquivo
# Aumentar se arquivos chegarem via OneDrive/rede e demoram para finalizar o download
$tempoEspera = 3

# ------------------------------------------------------------------------------
# SCRIPT — não é necessário editar abaixo desta linha
# ------------------------------------------------------------------------------

# Verifica se a pasta de destino existe; tenta criar se não existir
if (-not (Test-Path $destino)) {
    Write-Host "⚠️  Pasta de destino não encontrada: $destino"
    Write-Host "    Tentando criar..."
    try {
        New-Item -ItemType Directory -Path $destino -Force | Out-Null
        Write-Host "✅ Pasta criada com sucesso."
    } catch {
        Write-Host "❌ Não foi possível criar a pasta de destino. Verifique o caminho e tente novamente."
        exit 1
    }
}

# Bloco de ação executado ao detectar um novo arquivo
$action = {
    $arquivo = $Event.SourceEventArgs.FullPath
    $ext = [System.IO.Path]::GetExtension($arquivo)

    if ($ext -in $extensoes) {
        Write-Host "🔄 Arquivo detectado: $arquivo. Aguardando finalização..."

        # Aguarda o arquivo terminar de ser salvo
        Start-Sleep -Seconds $tempoEspera

        # Verifica se o arquivo ainda existe (pode ter sido movido ou deletado)
        if (-not (Test-Path $arquivo)) {
            Write-Host "⚠️  Arquivo não encontrado após espera: $arquivo"
            return
        }

        # Tenta mover o arquivo
        try {
            Move-Item -Path $arquivo -Destination $destino -Force
            $nome = [System.IO.Path]::GetFileName($arquivo)
            Write-Host "✅ Movido: $nome → $destino"
        } catch {
            Write-Host "❌ Erro ao mover '$arquivo': $_"
        }
    }
}

# Registra o monitoramento para cada pasta configurada
$watchers = @()
foreach ($pasta in $pastas) {
    if (Test-Path $pasta) {
        $w = New-Object System.IO.FileSystemWatcher
        $w.Path = $pasta
        $w.EnableRaisingEvents = $true
        Register-ObjectEvent $w Created -Action $action | Out-Null
        $watchers += $w
        Write-Host "🚀 Monitorando: $pasta"
    } else {
        Write-Host "⚠️  Pasta não encontrada (ignorada): $pasta"
    }
}

Write-Host ""
Write-Host "👀 Aguardando arquivos com extensões: $($extensoes -join ', ')"
Write-Host "   Pressione Ctrl+C para encerrar."
Write-Host ""

# Mantém o script em execução
try {
    while ($true) { Start-Sleep -Seconds 1 }
} finally {
    # Limpeza ao encerrar
    foreach ($w in $watchers) { $w.Dispose() }
    Get-EventSubscriber | Unregister-Event
    Write-Host "🛑 Monitoramento encerrado."
}
