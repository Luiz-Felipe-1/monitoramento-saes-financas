# Monitoramento contínuo do Saes Finanças (Prometheus + Grafana)

Trabalho final da disciplina **Observability and Log Analysis**, turma 2026 – MBA CLC & DevOps_17 (Faculdade Impacta), professor Yuri Rodrigues de Menezes.

**Grupo 2:** Luiz Felipe de Castro Saes, Marcos Foresti Cavali e Marcos Vinicius Franco Romualdo.

O trabalho monta monitoramento contínuo, num ambiente de teste, do gerenciador financeiro do grupo. Ele cobre desempenho, disponibilidade e segurança, com dashboards no Grafana e alertas no Telegram.

## Relatório

O relatório está em [relatorio/Relatorio_Trabalho_Final_Continuous_Monitoring.pdf](relatorio/Relatorio_Trabalho_Final_Continuous_Monitoring.pdf). Há também uma versão `.html`, com as imagens embutidas.

Além da implantação e dos testes de falha, ele analisa um incidente real de cerca de 8 horas (seção 7.3), causado por travamentos das CPUs virtuais da VM da aplicação.

## Arquitetura

| VM | IP | Papel |
|---|---|---|
| Financeiro | 192.168.0.210 | Aplicação (web, API, PostgreSQL) em Docker, mais node_exporter, cAdvisor, postgres_exporter e o repassador das métricas da API |
| Prometheus | 192.168.0.211 | Prometheus, Alertmanager (envio pelo Telegram), blackbox_exporter e node_exporter |
| Grafana | 192.168.0.212 | Grafana, com o Prometheus como fonte de dados e os dashboards provisionados |

## Estrutura

- `configuracoes/vm-prometheus-211/`: `prometheus.yml`, `blackbox.yml`, `alertmanager.yml`, os 12 arquivos de regras de alerta em `rules/` e os testes unitários em `testes/`, que cobrem as 14 regras em 13 cenários. Para rodar na VM do Prometheus:

  ```
  promtool test rules testes-regras-disponibilidade.yml testes-regras-desempenho-seguranca.yml
  ```
- `configuracoes/vm-financeiro-210/`: o `docker-compose.yml` dos coletores, a configuração do repassador nginx e um `.env.exemplo`.
- `configuracoes/vm-grafana-212/`: o provisionamento da fonte de dados e dos dashboards.
- `dashboards-grafana/`: os 5 dashboards exportados em JSON.
- `scripts/`: scripts de diagnóstico usados na investigação do incidente.

## Segredos

Nenhum segredo vai no repositório:

- O token do bot do Telegram fica num arquivo à parte na VM (`bot_token_file`).
- O `chat_id` foi trocado por `<ID_DO_CHAT_TELEGRAM>`.
- A conexão do postgres_exporter está em `.env.exemplo`, com valores fictícios.
