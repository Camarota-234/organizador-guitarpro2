# 🎸 organizador_GuitarPro

Script para mover arquivos de tablatura automaticamente para a pasta correta assim que forem detectados nas suas pastas de **Downloads** ou **Área de Trabalho**.

Utiliza o `FileSystemWatcher` nativo do Windows (via PowerShell), sem necessidade de instalar nenhuma dependência externa.

---

## ✅ Pré-requisitos

- Windows 10 ou superior
- PowerShell 5.1 ou superior (já incluído no Windows)

---

## ⚙️ Configuração

Abra o arquivo `mover_arquivos.ps1` em qualquer editor de texto (Bloco de Notas, VS Code, etc.) e edite a seção de configuração no topo do arquivo:

```powershell
# Pasta de destino onde os arquivos serão movidos
$destino = "$env:USERPROFILE\CAMINHO\PARA\SUA\PASTA\DESTINO"

# Extensões monitoradas
$extensoes = @(".gp", ".gpx", ".gp3", ".gp4", ".gp5")

# Pastas monitoradas
$pastas = @(
    "$env:USERPROFILE\Downloads",
    "$env:USERPROFILE\Desktop"
)
```

### 📁 Exemplos de caminhos de destino

| Situação | Exemplo de caminho |
|---|---|
| Pasta local | `"$env:USERPROFILE\Documentos\GuitarPro"` |
| OneDrive pessoal | `"$env:USERPROFILE\OneDrive\GuitarPro"` |
| OneDrive corporativo | `"$env:USERPROFILE\OneDrive - Empresa\GuitarPro"` |
| Pasta em outro disco | `"D:\Minhas Tablaturas"` |

> 💡 `$env:USERPROFILE` é uma variável do Windows que representa automaticamente a pasta do seu usuário (ex: `C:\Users\SeuNome`). Não é necessário substituí-la.

### 🎵 Personalizando as extensões monitoradas

O script foi criado para arquivos Guitar Pro, mas pode ser adaptado para qualquer tipo de arquivo. Basta alterar a variável `$extensoes`:

```powershell
# Exemplo para arquivos de áudio
$extensoes = @(".mp3", ".wav", ".flac")

# Exemplo para PDFs
$extensoes = @(".pdf")

# Exemplo para imagens
$extensoes = @(".jpg", ".jpeg", ".png")
```

---

## ▶️ Como executar

### Execução manual

1. Clique com o botão direito em `mover_arquivos.ps1`
2. Selecione **"Executar com PowerShell"**

Ou, via terminal PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File ".\mover_arquivos.ps1"
```

> ⚠️ **Nota sobre política de execução:** O Windows pode bloquear a execução de scripts por padrão. A flag `-ExecutionPolicy Bypass` contorna isso apenas para aquela execução, sem alterar configurações do sistema.

---

## 🚀 Executar automaticamente na inicialização do Windows

Para que o script rode toda vez que você ligar o computador, siga os passos abaixo.

### 1. Configurar o arquivo `.bat`

Abra o arquivo `iniciar_mover_arquivos.bat` e ajuste o caminho para onde você salvou o projeto:

```bat
set SCRIPT=%USERPROFILE%\github\organizador_GuitarPro\mover_arquivos.ps1
```

Substitua `github\organizador_GuitarPro` pelo caminho real onde você clonou ou salvou o repositório.

### 2. Adicionar à pasta de inicialização do Windows

1. Pressione **`Win + R`** e execute:
   ```
   shell:startup
   ```
2. Copie o arquivo `iniciar_mover_arquivos.bat` para essa pasta
3. Reinicie o computador — o script passará a rodar automaticamente em segundo plano

---

## 🗂️ Estrutura do repositório

```
organizador_GuitarPro/
├── mover_arquivos.ps1          # Script principal
├── iniciar_mover_arquivos.bat  # Atalho para inicialização automática
└── README.md
```

---

## 🔍 Como funciona

1. O script registra um **observador de eventos** (`FileSystemWatcher`) nas pastas configuradas
2. Quando um novo arquivo é criado em qualquer uma dessas pastas, o evento é disparado
3. O script verifica se a extensão do arquivo está na lista de extensões monitoradas
4. Se estiver, aguarda alguns segundos (para garantir que o arquivo terminou de ser salvo/baixado) e então o move para a pasta de destino

---

## ❓ Problemas comuns

**O script não move o arquivo imediatamente**
> Normal. Há um tempo de espera intencional (`$tempoEspera`) para garantir que o download ou cópia do arquivo esteja completo antes de movê-lo. Você pode ajustar esse valor no início do script.

**O script não inicia ao ligar o computador**
> Verifique se o arquivo `.bat` está corretamente na pasta `shell:startup` e se o caminho para o `.ps1` está correto.

**Aparece um erro de "permissão negada"**
> Verifique se você tem permissão de escrita na pasta de destino.

---

## 📄 Licença

MIT — sinta-se livre para usar, modificar e distribuir.
