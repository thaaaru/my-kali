# Quick Start Guide

## First Time Setup

```bash
# 1. Build the image (takes 15-30 minutes)
./scripts/build.sh

# 2. Start the container
./scripts/start.sh

# 3. Connect to the container
./scripts/connect.sh
```

You're now inside your Kali Linux environment!

## Daily Usage

```bash
# Start container
./scripts/start.sh

# Connect to container
./scripts/connect.sh

# When done, stop container
./scripts/stop.sh
```

## Helper Scripts

| Script | Purpose |
|--------|---------|
| `./scripts/build.sh` | Build the Docker image |
| `./scripts/start.sh` | Start the container |
| `./scripts/stop.sh` | Stop the container |
| `./scripts/connect.sh` | Connect to running container |
| `./scripts/status.sh` | Show container status and resource usage |
| `./scripts/update.sh` | Update all packages inside container |
| `./scripts/rebuild.sh` | Rebuild image from scratch |
| `./scripts/backup.sh` | Backup all your data |

## Common Tasks

### Network Scanning

```bash
# Inside the container
nmap -sV -sC target.com -oA /root/scans/target
```

### Web Testing

```bash
gobuster dir -u http://target.com -w /usr/share/wordlists/dirb/common.txt
sqlmap -u "http://target.com/page?id=1" --batch
```

### Start Metasploit

```bash
msfconsole
```

## Where is My Data?

All your data persists in the `./data/` directory:

- `data/scans/` - Scan results
- `data/reports/` - Reports
- `data/loot/` - Captured credentials/hashes
- `data/exploits/` - Custom exploits
- `data/tools/` - Additional tools
- `data/wordlists/` - Custom wordlists

## Need Help?

See the full [README.md](README.md) for detailed documentation.

## Troubleshooting

### Container won't start
```bash
docker-compose logs kali
```

### Need to rebuild
```bash
./scripts/rebuild.sh
```

### Check container status
```bash
./scripts/status.sh
```
