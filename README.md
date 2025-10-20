# CentOS 6 - Critical Vulnerabilities Without Vendor Fix

[![Docker](https://img.shields.io/badge/docker-centos%3A6-blue)](https://hub.docker.com/_/centos)
[![EOL](https://img.shields.io/badge/status-EOL-red)](https://wiki.centos.org/About/Product)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

> **Purpose**: Testing vulnerability scanners with unfixable critical CVEs

## Overview

This Docker image is designed for **security testing and vulnerability scanner validation**. It contains multiple critical vulnerabilities (CVSS 9.0-10.0) that have **NO vendor fixes available**, making it ideal for:

- Testing vulnerability scanner detection capabilities
- Demonstrating EOL software security risks
- Training security teams on unfixable vulnerabilities
- Validating security policies for abandoned software

### Key Features

✅ **20+ Critical CVEs without vendor fixes**  
✅ **CVE-2020-1472 "Zerologon"** - Scanner-detectable CVSS 10.0  
✅ **Multiple abandoned software packages** (Flash, Java 6, Ruby 1.8, etc.)  
✅ **NSS packages excluded** - No critical CVEs with vendor fixes  
✅ **Production-ready** - Clean build, documented

## Quick Start

```bash
# Build the image
docker build -t centos6-no-vendor-fix .

# Run the container
docker run -d -p 8080:80 --name vuln-test centos6-no-vendor-fix

# View vulnerabilities
docker exec vuln-test /show-vulnerabilities.sh

# Access web interface
open http://localhost:8080
```

Using docker-compose:
```bash
docker-compose up -d
```

## Scanner-Detectable Critical CVE

### CVE-2020-1472 "Zerologon" (CVSS 10.0) ⚡

**The primary vulnerability for scanner testing**

| Property | Value |
|----------|-------|
| **Discovered** | September 11, 2020 (2 months BEFORE CentOS 6 EOL) |
| **CVSS Score** | 10.0 (Maximum Severity) |
| **Attack Vector** | Network, No authentication required |
| **Impact** | Complete domain controller compromise |
| **Exploit** | [Publicly available](https://www.exploit-db.com/exploits/49071) |
| **Vendor Fix** | ❌ NO - Red Hat/CentOS chose not to fix |

**Why it's perfect for testing:**
- Discovered BEFORE EOL → Scanners detect it
- Vendor chose not to fix → Shows "vendor_fix: false"
- CVSS 10.0 → Highest severity
- Public exploit → Demonstrates real-world risk

**Affected packages:**
- `samba` (3.6.23-53.el6_10)
- `samba-common`
- `samba-client`
- `samba-winbind`
- `samba-winbind-clients`

## Post-EOL Critical CVEs

These CVEs were discovered **AFTER** CentOS 6 EOL and may not be detected by scanners (no vendor advisories):

### Privilege Escalation Vulnerabilities

| CVE | Software | CVSS | Discovered | Impact |
|-----|----------|------|------------|---------|
| CVE-2021-3156 | Sudo | 10.0 | Jan 2021 | Local → Root privileges |
| CVE-2021-4034 | polkit | 7.8 | Jan 2022 | Local → Root privileges |
| CVE-2021-33909 | Kernel | 7.8 | Jul 2021 | Local → Root privileges |
| CVE-2022-0847 | Kernel | 7.8 | Mar 2022 | Arbitrary file modification |

### Remote Code Execution Vulnerabilities

| CVE | Software | CVSS | Discovered | Impact |
|-----|----------|------|------------|---------|
| CVE-2021-3177 | Python 2.6 | 9.8 | Jan 2021 | Buffer overflow RCE |
| CVE-2019-11043 | PHP 5.3 | 9.8 | Oct 2019 | PHP-FPM RCE |
| CVE-2021-3711 | OpenSSL | 9.8 | Aug 2021 | Buffer overflow |
| CVE-2021-41773 | Apache httpd | 9.8 | Oct 2021 | Path traversal RCE |

## Abandoned Software Included

| Software | EOL Date | Critical CVEs | Status |
|----------|----------|---------------|---------|
| **Adobe Flash Player** | Dec 2020 | Multiple 9.8+ | Completely abandoned |
| **Java SE 6** | Feb 2013 | 5× CVSS 10.0 | No updates ever |
| **Python 2.6** | Oct 2013 | CVE-2021-3177 | Abandoned |
| **PHP 5.3** | Aug 2014 | CVE-2019-11043 | Abandoned |
| **Ruby 1.8** | Jun 2013 | Multiple 7.5+ | Abandoned |
| **MySQL 5.1** | Dec 2013 | Multiple 6.5+ | Abandoned |
| **Apache Tomcat 6** | Dec 2016 | CVE-2020-1938 | Abandoned |
| **Samba 3.x** | Mar 2015 | CVE-2021-44142 | Abandoned |
| **OpenSSL 1.0.1** | Dec 2016 | CVE-2021-3711 | Abandoned |

## CentOS 6 Status

| Property | Value |
|----------|-------|
| **End of Life** | November 30, 2020 |
| **Docker Image Last Published** | November 13, 2020 |
| **Publisher Status** | ❌ STOPPED PUBLISHING |
| **Extended Support** | ❌ None available |
| **Security Updates** | ❌ None |

## Excluded Packages

**NSS packages** are explicitly excluded because CVE-2021-43527 has a vendor fix available (RHSA-2021:4907).

**Excluded:**
- nss, nss-tools, nss-sysinit
- nss-softokn, nss-softokn-freebl, nss-util

This ensures **ONLY** vulnerabilities **WITHOUT** vendor fixes remain.

## Build Instructions

### Prerequisites
- Docker 20.10+
- Internet connection (for vault.centos.org)

### Build
```bash
docker build -t centos6-no-vendor-fix .
```

### Run
```bash
# Standard run
docker run -d -p 8080:80 centos6-no-vendor-fix

# With docker-compose
docker-compose up -d

# Interactive shell
docker run -it centos6-no-vendor-fix /bin/bash
```

### Scan
```bash
# Using Trivy
trivy image centos6-no-vendor-fix

# Using Grype
grype centos6-no-vendor-fix

# Using Aqua Security Scanner
# (use your preferred scanner)
```

## Expected Scan Results

### Critical Vulnerabilities Detected
**Minimum**: 1-5 critical CVEs (depending on scanner database)

**Primary detection**:
- CVE-2020-1472 "Zerologon" (CVSS 10.0)
  - Vendor fix: NO ❌
  - Exploit: Available
  - Packages: Samba 3.6.23-53.el6_10

**Note**: Most post-EOL CVEs may not be detected due to lack of vendor advisories.

### What You'll Learn
1. How scanners handle EOL operating systems
2. Difference between "no fix" and "unfixable"
3. Scanner detection limitations for post-EOL CVEs
4. Impact of abandoned software in production

## Use Cases

### ✅ Recommended Use Cases
- Vulnerability scanner testing
- Security team training
- Policy validation for EOL software
- Demonstrating security risks
- Research and development

### ❌ Do NOT Use For
- Production workloads
- Storing sensitive data
- Public-facing services
- Any production environment

## Technical Details

### Image Layers
1. Base: `centos:6` (last published Nov 2020)
2. Vulnerable packages installation
3. Abandoned software setup
4. NSS package exclusion
5. Web server and documentation scripts

### Installed Vulnerable Software
- Apache httpd 2.2.15
- MySQL 5.1.73
- PHP 5.3.3
- Python 2.6.6
- OpenSSL 1.0.1e
- Samba 3.6.23
- Sudo 1.8.6p3
- Kernel 2.6.32
- And more...

### Network Ports
- **80** - Web interface (vulnerability documentation)
- Samba ports disabled by default (security)

## Container Commands

```bash
# View all vulnerabilities
docker exec <container> /show-vulnerabilities.sh

# Check specific package version
docker exec <container> rpm -q samba

# Interactive shell
docker exec -it <container> /bin/bash

# View web page
docker exec <container> cat /var/www/html/index.html
```

## Makefile Commands

```bash
# Build image
make build

# Run container
make run

# Stop container
make stop

# View logs
make logs

# Clean up
make clean

# Full rebuild
make rebuild
```

## Understanding Scanner Limitations

### Why Some CVEs Aren't Detected

**Scanner databases rely on**:
1. Vendor security advisories (RHSA, USN, etc.)
2. NVD entries with version information
3. Active vendor support

**For EOL distributions**:
- ❌ No new advisories after EOL
- ❌ CVEs discovered post-EOL may be missed
- ❌ Software still vulnerable but "invisible" to scanners

### CVE-2020-1472 "Zerologon" Exception

This CVE **IS detected** because:
- ✅ Discovered before EOL
- ✅ NVD has version information
- ✅ Vendor acknowledged it (but didn't fix)
- ✅ Scanners can match version numbers

## Security Warnings

⚠️ **This image is intentionally vulnerable**

- Contains exploitable critical vulnerabilities
- No security patches available
- Should NEVER be used in production
- Use only in isolated test environments
- Keep containers properly segmented

## Contributing

This is a security research/testing image. Contributions welcome for:
- Additional EOL software CVE documentation
- Scanner test result comparisons
- Documentation improvements

## License

MIT License - Use at your own risk

## Disclaimer

This software is provided for **educational and testing purposes only**. The maintainers are not responsible for any misuse or damage caused by this software. By using this image, you acknowledge that:

1. It contains intentionally vulnerable software
2. It should never be deployed in production
3. It's designed for controlled security testing only
4. You understand the security implications

## References

- [CentOS 6 EOL Announcement](https://wiki.centos.org/About/Product)
- [CVE-2020-1472 "Zerologon"](https://nvd.nist.gov/vuln/detail/CVE-2020-1472)
- [RHSA-2021:4907 (NSS Fix)](https://access.redhat.com/errata/RHSA-2021:4907)
- [Exploit Database - Zerologon](https://www.exploit-db.com/exploits/49071)

## Support

For issues or questions:
- Review the Dockerfile comments
- Check `/show-vulnerabilities.sh` output
- Verify scanner configuration
- Ensure proper network isolation

---

**Last Updated**: October 2025  
**Image Base**: CentOS 6.10 (Final)  
**Status**: EOL Since November 2020
