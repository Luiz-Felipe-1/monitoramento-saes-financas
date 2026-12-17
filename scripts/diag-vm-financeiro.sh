#!/bin/bash
# Gravador de diagnostico (somente leitura). Uma linha a cada 10 s.
t() { curl -s -o /dev/null -m 8 -w "%{time_total}" "$@" 2>/dev/null || echo ERRO; }
while true; do
  l=$(cut -d" " -f1-3 /proc/loadavg)
  d=$(ps -eo stat,comm | awk '$1 ~ /^D/ {print $2}' | sort | uniq -c | tr "\n" ",")
  p9187=$(t http://127.0.0.1:9187/metrics); p8081=$(t http://127.0.0.1:8081/metrics)
  p9464=$(t http://127.0.0.1:9464/metrics); p9100=$(t http://127.0.0.1:9100/metrics)
  dping=$(t --unix-socket /var/run/docker.sock http://localhost/_ping)
  s=$(date +%s.%N)
  timeout 8 docker exec repassador-metricas-api nslookup api 127.0.0.11 >/dev/null 2>&1; rc=$?
  dns=$(awk -v a="$s" -v b="$(date +%s.%N)" 'BEGIN{printf "%.3f", b-a}')
  echo "$(date +%T) load=[$l] Dstate=[$d] 9187=$p9187 8081=$p8081 9464=$p9464 9100=$p9100 dockerping=$dping dns_exec=${dns}s(rc=$rc)" >> ~/monitoring/diag.log
  sleep 10
done
