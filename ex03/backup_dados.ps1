# 1. Capturar o primeiro argumento que o utilizador digitou na consola [cite: 17, 55]
$ficheiro = $args[0]

# 2. VALIDAÇÃO 1: Verificar se o utilizador se ESQUECEU de digitar o nome do ficheiro [cite: 18]
if ($null -eq $ficheiro) {
    Write-Output "Uso correto: .\backup_dados.ps1 <nome_do_ficheiro>"
    Exit
}

# 3. VALIDAÇÃO 2: Se o utilizador digitou o nome, verificar se o ficheiro EXISTE na pasta [cite: 21, 55]
if (Test-Path $ficheiro) {
    # SE EXISTIR: Faz a cópia adicionando ".bak" no fim do nome 
    Copy-Item $ficheiro "$ficheiro.bak"
    Write-Output "Backup de $ficheiro criado com sucesso!"
} else {
    # SE NÃO EXISTIR: Mostra a mensagem de erro [cite: 23]
    Write-Output "Erro: O ficheiro $ficheiro não foi encontrado."
}