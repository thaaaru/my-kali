# Custom Kali Linux Docker Environment

A comprehensive, CLI-based Kali Linux Docker container with persistent storage, built for CTF challenges, penetration testing practice, and security research.

## Features

- **Base**: Kali Linux Rolling with `kali-linux-large` metapackage
- **Interface**: CLI-only (headless) for optimal performance
- **Persistent Storage**: All scan results, reports, and data persist across container restarts
- **Comprehensive Toolset**: Includes nmap, Metasploit, Burp Suite, Wireshark, SQLmap, John, Hydra, and many more
- **Network Capabilities**: Configured with necessary capabilities for security tools

## Prerequisites

- Docker Engine (20.10+)
- Docker Compose (1.29+)
- At least 15GB of free disk space
- Sufficient RAM (minimum 4GB, recommended 8GB+)

## Quick Start

### 1. Build the Image

```bash
docker-compose build
```

This will take 15-30 minutes depending on your internet connection and system performance.

### 2. Start the Container

```bash
docker-compose up -d
```

### 3. Access the Container

```bash
docker-compose exec kali /bin/bash
```

Or use the helper script:

```bash
./scripts/connect.sh
```

### 4. Stop the Container

```bash
docker-compose down
```

## Directory Structure

```
my-kali/
├── Dockerfile                 # Docker image definition
├── docker-compose.yml         # Docker Compose configuration
├── README.md                  # This file
├── .gitignore                # Git ignore rules
├── scripts/                   # Helper scripts
│   ├── build.sh              # Build the image
│   ├── connect.sh            # Connect to container
│   ├── start.sh              # Start container
│   └── stop.sh               # Stop container
└── data/                      # Persistent storage (mounted to container)
    ├── scans/                # Network/port scan results
    ├── reports/              # Penetration test reports
    ├── loot/                 # Captured credentials, hashes, data
    ├── exploits/             # Custom exploit scripts
    ├── tools/                # Additional tools you install
    └── wordlists/            # Custom wordlists
```

## Included Tools

### Network Scanning
- nmap - Network mapper
- masscan - Fast port scanner
- rustscan - Modern port scanner
- netdiscover - Network discovery

### Web Application Testing
- burpsuite - Web proxy and scanner
- sqlmap - SQL injection tool
- nikto - Web server scanner
- dirb, gobuster, ffuf - Directory brute-forcing
- wfuzz - Web fuzzer
- wafw00f - WAF detection
- sublist3r - Subdomain enumeration

### Exploitation
- metasploit-framework - Exploitation framework
- exploitdb - Exploit database
- searchsploit - Exploit search
- impacket-scripts - Network protocol scripts

### Password Cracking
- john - John the Ripper
- hashcat - GPU-accelerated password cracker
- hydra - Network login cracker
- crackmapexec - Network authentication testing

### Wireless
- aircrack-ng - Wireless security suite

### Network Analysis
- wireshark - Network protocol analyzer
- tshark - Terminal-based Wireshark
- tcpdump - Packet analyzer

### Post-Exploitation
- mimikatz - Windows credential extraction
- bloodhound - Active Directory analysis
- powersploit - PowerShell post-exploitation

### Utilities
- tmux - Terminal multiplexer
- vim, nano - Text editors
- git - Version control
- Python3, Go, Ruby, Node.js - Programming languages
- pwntools - CTF framework

## Usage Examples

### Network Scanning

```bash
# Quick scan
nmap -sV -sC target.com

# Save results
nmap -sV -sC -oA /root/scans/target target.com

# Fast scan with rustscan
rustscan -a target.com -- -sV -sC
```

### Web Application Testing

```bash
# Directory enumeration
gobuster dir -u http://target.com -w /usr/share/wordlists/dirb/common.txt -o /root/scans/gobuster-results.txt

# SQL injection testing
sqlmap -u "http://target.com/page?id=1" --batch --output-dir=/root/scans/sqlmap
```

### Password Cracking

```bash
# Crack with John
john --wordlist=/usr/share/wordlists/rockyou.txt /root/loot/hashes.txt

# Crack with Hashcat
hashcat -m 0 -a 0 /root/loot/hashes.txt /usr/share/wordlists/rockyou.txt
```

### Using Metasploit

```bash
# Start Metasploit
msfconsole

# Update Metasploit
msfupdate
```

## Persistent Storage

All data stored in these directories will persist across container restarts:

- `/root/scans` → `./data/scans` - Store all your scan outputs here
- `/root/reports` → `./data/reports` - Save your penetration test reports
- `/root/loot` → `./data/loot` - Store captured credentials, hashes, files
- `/root/exploits` → `./data/exploits` - Your custom exploits
- `/root/tools` → `./data/tools` - Additional tools you download
- `/root/wordlists` → `./data/wordlists` - Custom wordlists

## Network Configuration

### Bridge Network (Default)

The container uses a custom bridge network by default. This provides isolation while allowing internet access.

### Host Network (Optional)

For full network access (useful for certain pentesting scenarios), edit `docker-compose.yml`:

```yaml
# Comment out the networks section and uncomment:
network_mode: "host"
```

**Warning**: Host network mode gives the container full access to your host's network stack.

## Advanced Configuration

### Enable Privileged Mode

Some tools may require privileged mode. Edit `docker-compose.yml`:

```yaml
privileged: true
```

### Share SSH Keys

To use your host SSH keys inside the container, uncomment in `docker-compose.yml`:

```yaml
volumes:
  - ~/.ssh:/root/.ssh:ro
```

### Update Tools

```bash
# Enter container
docker-compose exec kali /bin/bash

# Update package lists
apt-get update

# Upgrade all packages
apt-get upgrade -y

# Update specific tool
apt-get install --only-upgrade <tool-name>
```

## Troubleshooting

### Container Won't Start

```bash
# Check logs
docker-compose logs kali

# Rebuild image
docker-compose build --no-cache
```

### Permission Issues

```bash
# Fix permissions on host
sudo chown -R $(whoami):$(whoami) data/
```

### Out of Space

```bash
# Clean up Docker
docker system prune -a

# Remove old images
docker image prune -a
```

### Tool Not Working

```bash
# Enter container
docker-compose exec kali /bin/bash

# Reinstall tool
apt-get install --reinstall <tool-name>
```

## Security Considerations

- **Legal Use Only**: Only use these tools on systems you own or have explicit permission to test
- **Data Security**: The `data/` directory may contain sensitive information. Ensure it's properly secured
- **Network Exposure**: Be careful when using host network mode
- **Updates**: Regularly update the container to get latest security patches

## Updating the Container

### Update Packages

```bash
docker-compose exec kali bash -c "apt-get update && apt-get upgrade -y"
```

### Rebuild Image

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## Backup and Restore

### Backup Your Data

```bash
tar -czf kali-backup-$(date +%Y%m%d).tar.gz data/
```

### Restore Data

```bash
tar -xzf kali-backup-YYYYMMDD.tar.gz
```

## Performance Tips

1. **Allocate Sufficient Resources**: Give Docker at least 4GB RAM and 2 CPUs
2. **Use SSD**: Store the container and data on SSD for better performance
3. **Limit Running Tools**: Don't run too many resource-intensive tools simultaneously
4. **Clean Up**: Regularly clean up old scan results and temporary files

## Contributing

Feel free to customize this setup for your needs:
- Add more tools to the Dockerfile
- Create custom scripts in the `scripts/` directory
- Extend the docker-compose configuration

## License

This is a custom configuration for Kali Linux. Kali Linux is a trademark of Offensive Security.

## Disclaimer

This tool is provided for educational and authorized security testing purposes only. Unauthorized access to computer systems is illegal. The authors are not responsible for any misuse or damage caused by this tool.

## Support

For issues with:
- **This setup**: Check the Troubleshooting section above
- **Kali Linux**: Visit https://www.kali.org/docs/
- **Specific tools**: Refer to the tool's official documentation

## Useful Resources

- [Kali Linux Documentation](https://www.kali.org/docs/)
- [Metasploit Documentation](https://docs.metasploit.com/)
- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)
- [HackTheBox](https://www.hackthebox.com/) - Practice platform
- [TryHackMe](https://tryhackme.com/) - Learning platform
- [OverTheWire](https://overthewire.org/) - CTF challenges
