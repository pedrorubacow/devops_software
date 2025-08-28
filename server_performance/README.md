Script em shell para analisar estatísticas básicas de servidor Linux.

## O que mostra
- Uso total de **CPU** (amostragem via `/proc/stat`)
- Uso de **memória** (livre, usado, disponível, %)
- Uso de **disco** (por filesystem e total)
- **Top 5 processos** por CPU e por memória
- **Versão do SO**, **uptime**, **load average**, **usuários logados**
- **Falhas de login** recentes (via `journalctl`/`lastb`, se disponíveis)

## Requisitos
Ferramentas comuns já presentes na maioria das distros:
`awk`, `free`, `df`, `ps`, `head`, `grep`, `sed`, `cut`, `tr`, `uptime`, `who`.
Para falhas de login: `journalctl` (systemd) ou `lastb` (util-linux) — pode precisar de `sudo`.

## Como usar
```bash
chmod +x server-stats.sh
./server-stats.sh
# ou para ver falhas de login (se necessário):
# sudo ./server-stats.sh