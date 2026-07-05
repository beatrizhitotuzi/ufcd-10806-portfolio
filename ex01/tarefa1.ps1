# 1. Criar as pastas (O Out-Null garante que o PowerShell não mostra texto no terminal)
mkdir "projeto_analise\dados" | Out-Null
mkdir "projeto_analise\backup" | Out-Null

# 2. Criar ficheiro e inserir conteúdo exato
Set-Content -Path "projeto_analise\metadados.txt" -Value "Pipeline de analise iniciado."

# 3. Copiar ficheiro para a pasta backup
Copy-Item -Path "projeto_analise\metadados.txt" -Destination "projeto_analise\backup\"

# 4. Mover e renomear ficheiro para a pasta dados
Move-Item -Path "projeto_analise\metadados.txt" -Destination "projeto_analise\dados\info.txt"