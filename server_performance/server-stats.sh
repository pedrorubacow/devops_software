#!/usr/bin/env bash
# server-stats.sh
# Script para coletar estatísticas básicas do servidor

set -euo pipefail

banner() {
  echo -e "\n==== $1 ====\n"
}

# --- Memória ---
mem_stats() {
  banner "Uso de Memória"
  free -m | awk 'NR==2{
    total=$2; used=$3; free=$4; avail=$7;
    printf "Total: %d MB | Usado: %d MB (%.1f%%) | Livre: %d MB | Disponível: %d MB (%.1f%%)\n",
           total, used, (used/total)*100, free, avail, (avail/total)*100;
  }'
}

# --- Disco ---
disk_stats() {
  banner "Uso de Disco (Total)"
  df -h --total -x tmpfs -x devtmpfs | awk 'END{
    printf "Total: %s | Usado: %s (%s) | Livre: %s\n", $2, $3, $5, $4
  }'
}

# --- CPU (placeholder) ---
cpu_stats() {
  banner "Uso de CPU"
  top -b -n1 | grep "Cpu(s)" | awk '{print "Uso total: " 100 - $8 "%"}'
}

# --- Top 5 processos (placeholder) ---
top_processes() {
  banner "Top 5 por CPU"
  ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
  banner "Top 5 por Memória"
  ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 6
}

# --- Main ---
mem_stats
disk_stats
cpu_stats
top_processes
