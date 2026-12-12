# Architecture Overview

## Data Flow

```
┌─────────┐     ┌──────────┐     ┌─────────────┐     ┌─────┐
│  Gmail  │────▶│PostgreSQL│────▶│ Evolution   │────▶│ CRM │
│ (Leads) │     │  (SSOT)  │     │   API       │     │     │
└─────────┘     └──────────┘     └─────────────┘     └─────┘
                                              │
                                              ▼
                                      ┌─────────────┐
                                      │  WhatsApp   │
                                      │  (Client)   │
                                      └─────────────┘
```

## Components

| Component | Responsibility |
|-----------|----------------|
| Lead Scraper | Extract leads from Gmail via Playwright |
| Database | PostgreSQL as Single Source of Truth |
| Evolution API | WhatsApp Business API wrapper |
| Campaign Processor | Batch processing of marketing campaigns |
| Health Watchdog | 24/7 monitoring with auto-recovery |

## Security

- Credentials stored in local vault (`~/.config/env/`)
- No secrets in code or git history
- TLS for all external communications
