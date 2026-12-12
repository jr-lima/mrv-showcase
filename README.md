# MRV Lead Automation Showcase

> **Sanitized portfolio version** — Internal infrastructure details, credentials, and real data removed.

## Visão Geral

Pipeline de automação de leads imobiliários em produção 24/7:
- **88.550+ leads** processados
- **18.600+ telefones** qualificados
- **SLA:** lead aceito em <10 min
- Arquitetura clean, deploy canônico, monitoramento completo

## Arquitetura

```
Gmail → PostgreSQL → Evolution API (WhatsApp) → CRM
```

| Camada | Tecnologia |
|--------|------------|
| Pipeline | Python 3.11+ (Playwright, psycopg, httpx) |
| WhatsApp | Evolution API v2.x (Docker) |
| Database | PostgreSQL (SSOT) |
| LLM Local | Ollama |
| AI Gateway | 9Router |
| Credenciais | Vault local (`~/.config/env/`) |
| Deploy | systemd services, health watchdogs |

## Estrutura do Projeto

```
mrv-showcase/
├── src/                 # Pipeline code (Python)
├── deploy/              # VPS deployment (systemd, scripts, infra)
├── docs/                # Arquitetura, operações, planos
├── scripts/             # Runner scripts (campanha, health checks)
├── .env.example         # Template de variáveis de ambiente
├── .gitignore
└── README.md
```

## Principais Funcionalidades

- **Lead Scraper:** Extração automatizada via Gmail/Playwright
- **WhatsApp Bridge:** Evolution API para envio/recebimento
- **Campaign Processor:** Processamento em lote de campanhas
- **Health Watchdog:** Monitoramento 24/7 com auto-recovery
- **Knowledge Graph:** Documentação viva com graphify

## Configuração

```bash
# Clone e configure
git clone https://github.com/jr-lima/mrv-showcase.git
cd mrv-showcase
cp .env.example .env
# Edite .env com suas credenciais

# Instale dependências
pip install -r requirements.txt  # ou use uv

# Execute testes
pytest tests/

# Deploy local (Docker Compose)
docker-compose up -d
```

## Variáveis de Ambiente

Veja `.env.example` para todas as variáveis necessárias:
- Database: `POSTGRES_*`
- Evolution API: `EVOLUTION_*`
- WhatsApp: `WHATSAPP_*`
- LLM: `OLLAMA_*`, `OPENROUTER_*`
- Monitoramento: `HEALTH_*`

## Métricas de Produção (Sanitizadas)

| Métrica | Valor |
|---------|-------|
| Leads processados | 88.550+ |
| Telefones qualificados | 18.600+ |
| Uptime pipeline | 99.9% |
| Tempo médio processamento | <10 min |

---

## 🔒 Segurança

Este repositório é uma **versão sanitizada** para portfólio:
- ❌ Nenhum IP real de servidores
- ❌ Nenhuma credencial real
- ❌ Nenhum dado de clientes/leads reais
- ❌ Nenhuma documentação interna/sensível
- ✅ Apenas estrutura, padrões e código de exemplo

**Original:** Repositório privado `jr-lima/mrv` (produção MRV)

---

*Parte do portfólio de José Costa de Lima Jr — [github.com/jr-lima](https://github.com/jr-lima)*
