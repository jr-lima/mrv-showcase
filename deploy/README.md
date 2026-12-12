# Deploy

Systemd service files and deployment scripts for VPS.

## Services

- `mrv-scraper.service` — Lead processor (24/7)
- `mrv-bridge.service` — API bridge
- `mrv-evo-poller.service` — WhatsApp poller
- `mrv-health-watchdog.service` — Health monitoring

## Usage

```bash
# Install services
sudo cp *.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now mrv-*.service

# Check status
sudo systemctl status mrv-*.service
```
