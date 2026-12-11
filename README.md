# linux-demo — Demonstração de comandos Linux

Script em Bash que demonstra comandos Linux seguros, sem alterar nada do
sistema: `pwd`, `ls`, `date`, `uname`, `df` resumido e a criação/leitura/
remoção de um arquivo temporário.

## Como rodar

```bash
bash linux_demo.sh
# ou
chmod +x linux_demo.sh
./linux_demo.sh
```

## Comandos demonstrados

| Comando | O que mostra |
|---|---|
| `pwd` | Pasta atual |
| `ls` | Arquivos da pasta (resumo) |
| `date` | Data e hora |
| `uname` | Sistema e arquitetura |
| `df -h /` | Espaço em disco |
| `mktemp` | Arquivo temporário seguro |
