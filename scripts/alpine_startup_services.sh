#!/bin/sh
set -e

# ------------------------------------------------------------
# Zabbix
# ------------------------------------------------------------

mkdir -p /etc/zabbix

if [ ! -f /etc/zabbix/zabbix_agentd.conf ]; then
    cat > /etc/zabbix/zabbix_agentd.conf <<'EOF'
Server=10.0.50.2
ServerActive=10.0.50.2
HostnameItem=system.hostname
ListenPort=10050
PidFile=/var/run/zabbix/zabbix_agentd.pid
LogFile=/var/log/zabbix/zabbix_agentd.log
EOF
fi

rc-update add zabbix-agentd default

# ------------------------------------------------------------
# SSH
# ------------------------------------------------------------

rc-update add sshd default

# ------------------------------------------------------------
# Cloud-init
# ------------------------------------------------------------

mkdir -p /etc/cloud/cloud.cfg.d

cat > /etc/cloud/cloud.cfg.d/99_pve.cfg <<'EOF'
datasource_list: [ NoCloud, ConfigDrive ]
EOF
