.PHONY: help build run stop restart logs shell clean verify scan info

help:
	@echo "End-of-Life Vulnerable System - Quick Commands"
	@echo ""
	@echo "⚠️  WARNING: Contains CRITICAL vulnerabilities with NO vendor support!"
	@echo ""
	@echo "Available commands:"
	@echo "  make build    - Build the vulnerable image"
	@echo "  make run      - Start the container"
	@echo "  make stop     - Stop the container"
	@echo "  make restart  - Restart the container"
	@echo "  make logs     - View container logs"
	@echo "  make shell    - Open shell in container"
	@echo "  make verify   - Verify EOL software versions"
	@echo "  make scan     - Quick Nmap vulnerability scan"
	@echo "  make clean    - Stop and remove everything"
	@echo "  make info     - Show vulnerability summary"

build:
	@echo "🔨 Building End-of-Life vulnerable image..."
	docker-compose build

run:
	@echo "🚀 Starting vulnerable container..."
	docker-compose up -d
	@sleep 3
	@echo ""
	@echo "✅ Container started!"
	@echo "🌐 Access: http://localhost:8080"
	@echo "🔍 PHP Info: http://localhost:8080/info.php"
	@echo "💣 Shellshock Test: http://localhost:8080/cgi-bin/test.sh"

stop:
	@echo "🛑 Stopping container..."
	docker-compose down

restart: stop run

logs:
	@echo "📋 Viewing logs (Ctrl+C to exit)..."
	docker-compose logs -f

shell:
	@echo "🐚 Opening shell in vulnerable container..."
	docker exec -it eol-vulnerable-system /bin/bash

verify:
	@echo "🔍 Verifying End-of-Life Software Versions..."
	@echo ""
	@echo "=== PHP Version (EOL July 2016) ==="
	@docker exec eol-vulnerable-system php -v 2>/dev/null || echo "❌ PHP not accessible"
	@echo ""
	@echo "=== Python Version (EOL January 2020) ==="
	@docker exec eol-vulnerable-system python --version 2>&1 || echo "❌ Python not accessible"
	@echo ""
	@echo "=== OpenSSL Version (EOL December 2016 - Heartbleed) ==="
	@docker exec eol-vulnerable-system openssl version 2>/dev/null || echo "❌ OpenSSL not accessible"
	@echo ""
	@echo "=== Bash Version (Shellshock era) ==="
	@docker exec eol-vulnerable-system bash --version 2>/dev/null | head -1 || echo "❌ Bash not accessible"
	@echo ""
	@echo "=== Ubuntu Version (EOL April 2024) ==="
	@docker exec eol-vulnerable-system cat /etc/lsb-release 2>/dev/null || echo "❌ OS info not accessible"
	@echo ""
	@echo "=== Apache Version ==="
	@docker exec eol-vulnerable-system apache2 -v 2>/dev/null | head -1 || echo "❌ Apache not accessible"

scan:
	@echo "🔍 Running Nmap vulnerability scan..."
	@echo "This may take a few minutes..."
	@echo ""
	nmap --script vuln -p 8080,8443 localhost || echo "❌ Nmap not installed. Run: brew install nmap"

info:
	@echo "╔════════════════════════════════════════════════════════════════╗"
	@echo "║     End-of-Life Vulnerable System - NO VENDOR SUPPORT         ║"
	@echo "╠════════════════════════════════════════════════════════════════╣"
	@echo "║                                                                ║"
	@echo "║  📦 EOL Software Included:                                     ║"
	@echo "║     • Ubuntu 14.04 (EOL April 2024) - 1000+ CVEs             ║"
	@echo "║     • PHP 5.5.9 (EOL July 2016) - 200+ CVEs                  ║"
	@echo "║     • Python 2.7.6 (EOL Jan 2020) - 100+ CVEs                ║"
	@echo "║     • OpenSSL 1.0.1f (EOL Dec 2016) - Heartbleed             ║"
	@echo "║     • Apache 2.4.7 (Outdated) - 30+ CVEs                     ║"
	@echo "║     • MySQL 5.5 (EOL Dec 2018) - 40+ CVEs                    ║"
	@echo "║     • Bash 4.3 (Shellshock vulnerable)                       ║"
	@echo "║                                                                ║"
	@echo "║  🔥 Critical Vulnerabilities:                                  ║"
	@echo "║     • Total CVEs: 1400+                                       ║"
	@echo "║     • Critical (CVSS 9.0-10.0): 50+                          ║"
	@echo "║     • Vendor Patches Available: NONE ❌                       ║"
	@echo "║                                                                ║"
	@echo "║  🎯 Key CVEs:                                                  ║"
	@echo "║     • CVE-2016-3074 (PHP) - CVSS 10.0                        ║"
	@echo "║     • CVE-2015-8935 (PHP) - CVSS 10.0                        ║"
	@echo "║     • CVE-2014-6271 (Shellshock) - CVSS 10.0                 ║"
	@echo "║     • CVE-2014-0160 (Heartbleed) - CVSS 9.8                  ║"
	@echo "║                                                                ║"
	@echo "║  🌐 Access Points:                                             ║"
	@echo "║     • HTTP: http://localhost:8080                             ║"
	@echo "║     • HTTPS: https://localhost:8443 (Heartbleed)             ║"
	@echo "║     • SSH: ssh -p 2222 localhost                             ║"
	@echo "║     • FTP: ftp localhost 2121                                ║"
	@echo "║                                                                ║"
	@echo "║  ⚠️  WARNING: Use ONLY in isolated test environments!         ║"
	@echo "║                                                                ║"
	@echo "╚════════════════════════════════════════════════════════════════╝"

clean:
	@echo "🧹 Cleaning up..."
	docker-compose down --rmi all --volumes
	@echo "✅ Cleanup complete"

test-shellshock:
	@echo "💣 Testing for Shellshock vulnerability..."
	curl -A "() { :; }; echo vulnerable" http://localhost:8080/cgi-bin/test.sh

test-heartbleed:
	@echo "💔 Testing for Heartbleed vulnerability..."
	@echo "Requires heartbleed testing tool. Install with:"
	@echo "git clone https://github.com/sensepost/heartbleed-poc.git"
	@echo "python heartbleed-poc/heartbleed-poc.py localhost -p 8443"

