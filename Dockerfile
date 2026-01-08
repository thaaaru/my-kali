# Custom Kali Linux Docker Image
# Base: kali-linux-large for comprehensive CTF/pentesting toolkit
FROM kalilinux/kali-rolling

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# Update and upgrade the system
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get dist-upgrade -y

# Install kali-linux-large metapackage
# This includes most commonly used tools for pentesting and CTF
RUN apt-get install -y kali-linux-large

# Install additional specific tools mentioned
# (Most are already in kali-linux-large, but ensuring they're present)
RUN apt-get install -y \
    nmap \
    metasploit-framework \
    burpsuite \
    wireshark \
    tshark \
    sqlmap \
    john \
    hydra \
    nikto \
    dirb \
    gobuster \
    enum4linux \
    smbclient \
    netcat-traditional \
    socat \
    tcpdump \
    aircrack-ng \
    hashcat \
    crackmapexec \
    exploitdb \
    searchsploit \
    responder \
    impacket-scripts \
    bloodhound \
    powershell-empire \
    powersploit \
    mimikatz \
    wafw00f \
    wfuzz \
    ffuf \
    sublist3r \
    amass \
    masscan \
    rustscan

# Install useful utilities
RUN apt-get install -y \
    git \
    curl \
    wget \
    vim \
    nano \
    tmux \
    screen \
    htop \
    net-tools \
    iputils-ping \
    dnsutils \
    whois \
    python3 \
    python3-pip \
    python3-venv \
    golang \
    ruby \
    nodejs \
    npm \
    jq \
    unzip \
    zip \
    p7zip-full \
    man-db \
    locate

# Install Python security tools and libraries
RUN pip3 install --no-cache-dir \
    pwntools \
    requests \
    beautifulsoup4 \
    scapy \
    impacket \
    pycryptodome \
    paramiko \
    colorama \
    termcolor

# Update locate database
RUN updatedb

# Clean up to reduce image size
RUN apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Create directories for persistent storage
RUN mkdir -p /root/scans \
             /root/reports \
             /root/loot \
             /root/exploits \
             /root/tools \
             /root/wordlists

# Set working directory
WORKDIR /root

# Create a welcome banner
RUN echo '#!/bin/bash\n\
echo "================================================"\n\
echo "  Custom Kali Linux - CTF & Pentesting Lab"\n\
echo "================================================"\n\
echo ""\n\
echo "Installed Metapackage: kali-linux-large"\n\
echo ""\n\
echo "Directory Structure:"\n\
echo "  /root/scans     - Store your scan results"\n\
echo "  /root/reports   - Save your reports"\n\
echo "  /root/loot      - Store captured data"\n\
echo "  /root/exploits  - Custom exploits"\n\
echo "  /root/tools     - Additional tools"\n\
echo "  /root/wordlists - Wordlists for attacks"\n\
echo ""\n\
echo "Common Tools Available:"\n\
echo "  - nmap, masscan, rustscan (Network scanning)"\n\
echo "  - metasploit-framework (Exploitation)"\n\
echo "  - burpsuite (Web proxy)"\n\
echo "  - sqlmap (SQL injection)"\n\
echo "  - john, hashcat, hydra (Password cracking)"\n\
echo "  - wireshark, tcpdump (Packet analysis)"\n\
echo "  - gobuster, ffuf, dirb (Directory bruteforce)"\n\
echo "  - nikto, wfuzz, wafw00f (Web scanning)"\n\
echo "  - and many more..."\n\
echo ""\n\
echo "================================================"\n\
' > /root/welcome.sh && chmod +x /root/welcome.sh

# Add welcome banner to bashrc
RUN echo '/root/welcome.sh' >> /root/.bashrc

# Default command
CMD ["/bin/bash"]
