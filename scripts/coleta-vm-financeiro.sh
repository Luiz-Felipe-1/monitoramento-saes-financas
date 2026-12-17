#!/bin/bash
# Coleta SOMENTE LEITURA na VM do financeiro (192.168.0.210).
# Rode como: sudo bash coleta-vm-financeiro.sh > ~/coleta.txt 2>&1
echo "== agora: $(date)"; uptime
echo "== boots"; journalctl --list-boots --no-pager | tail -3
echo "== kernel/dmesg (ultimas 150 linhas)"; dmesg -T | tail -150
echo "== journal 05:55-06:40 (docker, containerd, kernel, systemd, logind)"
journalctl --since "05:55" --until "06:40" --no-pager | grep -viE "veth|docker0|br-[0-9a-f]+" | tail -200
echo "== journal 14:15-14:30"
journalctl --since "14:15" --until "14:30" --no-pager | grep -viE "veth|docker0|br-[0-9a-f]+" | tail -200
echo "== suspend/sleep/freeze/oom"
journalctl --since "05:00" --no-pager | grep -iE "suspend|sleep|resum|freez|frozen|oom|out of memory|hung task|blocked for|soft lockup|clock|time has been changed|timesync|chrony|ntp" | tail -60
echo "== docker daemon"; systemctl status docker containerd --no-pager | head -40
echo "== config do journald (persistente?)"; ls /var/log/journal 2>&1 | head -3
