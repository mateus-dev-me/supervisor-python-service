#!/bin/bash

### CONFIGURAÇÕES ###
NOME="meu_servico"
CAMINHO="/caminho/para"
SCRIPT="app.py"
USUARIO="www-data"
LOGDIR="/var/log/$NOME"
CONF="/etc/supervisor/conf.d/$NOME.conf"
PYTHON="/usr/bin/python3"

### CRIAR DIRETÓRIO DE LOG ###
echo "[2/6] Criando diretórios de log em $LOGDIR..."
mkdir -p "$LOGDIR"
chown -R $USUARIO:$USUARIO "$LOGDIR"

### GERAR ARQUIVO DE CONFIGURAÇÃO ###
echo "[3/6] Criando arquivo de configuração em $CONF..."
cat <<EOF > "$CONF"
[program:$NOME]
command=$PYTHON $CAMINHO/$SCRIPT
directory=$CAMINHO
user=$USUARIO
autostart=true
autorestart=true
startsecs=5
stdout_logfile=$LOGDIR/out.log
stderr_logfile=$LOGDIR/err.log
stdout_logfile_maxbytes=50MB
stderr_logfile_maxbytes=50MB
environment=PYTHONUNBUFFERED="1",ENV="prod"
EOF

### RECARREGAR CONFIGURAÇÕES DO SUPERVISOR ###
echo "[4/6] Recarregando configurações..."
supervisorctl reread
supervisorctl update

### INICIAR SERVIÇO ###
echo "[5/6] Iniciando o serviço..."
supervisorctl start "$NOME"

### STATUS ###
echo "[6/6] Status do serviço:"
supervisorctl status "$NOME"
