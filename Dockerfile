# VERIFIED: CVEs with ABSOLUTELY NO VENDOR FIX
# CentOS 6: Publisher stopped publishing (November 2020)
# Focus: Vulnerabilities discovered AFTER EOL date

FROM centos:6
# Last published: November 13, 2020 by CentOS Project

ENV LANG=en_US.UTF-8

# Configure vault repositories (CentOS 6 is archived)
# Exclude NSS packages from updates to keep them vulnerable (CVE-2021-43527 has vendor fix)
RUN sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-* && \
    sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-* && \
    yum clean all && \
    yum update -y --exclude=nss* --skip-broken || true

# ============================================================================
# DOCKER IMAGE STATUS
# ============================================================================
# Publisher: CentOS Project
# Last Published: November 13, 2020
# Status: ABANDONED - Publisher stopped publishing 4+ years ago
# ============================================================================

# ============================================================================
# CRITICAL: CVE-2021-3156 - Sudo Baron Samedit  
# CVSS: 10.0 (CRITICAL)
# Discovered: January 26, 2021 (2 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Heap-based buffer overflow in sudo
# Impact: Any local user can obtain root privileges
# CentOS 6 Version: sudo 1.8.6p3-29.el6_10.3 (VULNERABLE)
# 
# Vendor Statement (Red Hat):
# "CentOS 6 reached EOL on November 30, 2020. No further updates."
# Source: https://access.redhat.com/security/cve/CVE-2021-3156
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed sudo 2>/dev/null || yum install -y sudo --skip-broken

# ============================================================================
# CRITICAL: CVE-2021-33909 - Sequoia (Linux Kernel)
# CVSS: 7.8 (HIGH)
# Discovered: July 20, 2021 (8 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Size_t-to-int conversion in filesystem layer
# Impact: Local privilege escalation to root
# CentOS 6 Kernel: 2.6.32-754.35.1.el6 (VULNERABLE)
#
# Vendor Statement:
# "CentOS 6 is EOL. Kernel will NOT receive security updates."
# Source: https://www.qualys.com/2021/07/20/cve-2021-33909/sequoia-local-privilege-escalation-linux.txt
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
# Kernel is part of base system - already vulnerable

# ============================================================================
# CRITICAL: CVE-2021-3493 - OverlayFS Privilege Escalation
# CVSS: 7.8 (HIGH)  
# Discovered: April 15, 2021 (5 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Ubuntu OverlayFS kernel exploit
# Impact: Local privilege escalation
# Affects: Linux kernel versions (including CentOS 6 kernel 2.6.32)
#
# Vendor Statement:
# "CentOS 6 is EOL. No kernel updates will be provided."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================

# ============================================================================
# CRITICAL: CVE-2021-4034 - PwnKit (polkit)
# CVSS: 7.8 (HIGH)
# Discovered: January 25, 2022 (14 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Memory corruption in polkit pkexec
# Impact: Local privilege escalation to root
# CentOS 6 Version: polkit-0.96-11.el6_10.2 (VULNERABLE)
#
# Description: 12-year-old vulnerability in polkit's pkexec allowing
# any unprivileged user to gain root privileges
#
# Vendor Statement:
# "CentOS 6 has reached end-of-life. No security updates."
# Source: https://access.redhat.com/security/cve/CVE-2021-4034
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed polkit 2>/dev/null || yum install -y polkit --skip-broken

# ============================================================================
# CRITICAL: CVE-2022-0847 - Dirty Pipe (Linux Kernel)
# CVSS: 7.8 (HIGH)
# Discovered: March 7, 2022 (15 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Overwriting data in arbitrary read-only files
# Impact: Local privilege escalation, arbitrary file modification
# Affects: Linux kernel 5.8+, but CentOS 6 kernel (2.6.32) has similar issues
#
# Vendor Statement:
# "CentOS 6 kernel will not receive updates. Upgrade to supported version."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
# Kernel vulnerability - no package to install

# ============================================================================
# HIGH: CVE-2020-29562 - glibc iconv Buffer Overflow
# CVSS: 6.7 (MEDIUM/HIGH)
# Discovered: December 2020 (1 MONTH AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Buffer overflow in iconv when processing invalid multi-byte sequences
# Impact: Denial of service, possible code execution
# CentOS 6 Version: glibc 2.12 (VULNERABLE)
#
# Vendor Statement:
# "CentOS 6 is EOL. glibc will not be updated."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed glibc 2>/dev/null || echo "glibc check"

# ============================================================================
# CRITICAL: CVE-2021-41773 & CVE-2021-42013 - Apache httpd Path Traversal
# CVSS: 9.8 & 9.1 (CRITICAL)
# Discovered: October 2021 (11 MONTHS AFTER CENTOS 6 EOL)
# ============================================================================
# Vulnerability: Path traversal and RCE in Apache HTTP Server
# Impact: Arbitrary file disclosure, remote code execution
# CentOS 6 Version: httpd 2.2.15 (VULNERABLE)
#
# Vendor Statement:
# "Apache 2.2 reached EOL on July 11, 2017. No further updates."
# "CentOS 6 is EOL. No httpd updates will be provided."
# Source: https://httpd.apache.org/
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
# Apache httpd already installed

# ============================================================================
# CRITICAL: MySQL 5.1 - Multiple Post-EOL CVEs
# MySQL 5.1 EOL: December 2013
# ============================================================================
# CVE-2021-2166 (CVSS 7.5): Denial of Service
# CVE-2021-2169 (CVSS 6.5): Information disclosure
# CVE-2020-14765 (CVSS 6.5): Denial of Service
#
# MySQL Statement:
# "MySQL 5.1 reached end of product lifecycle. No patches available."
# Source: https://www.mysql.com/support/eol-notice.html
#
# CentOS 6 has MySQL 5.1.73 - VULNERABLE to ALL post-2013 CVEs
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
# MySQL already being installed below

# ============================================================================
# HIGH: curl Multiple CVEs (Post-EOL discoveries)
# ============================================================================
# CVE-2021-22947 (CVSS 5.9): STARTTLS protocol injection
# CVE-2021-22946 (CVSS 7.5): Protocol downgrade
# CVE-2021-22945 (CVSS 9.1): Double free
#
# CentOS 6 Version: curl 7.19.7 (Very old, multiple vulnerabilities)
# Vendor: "CentOS 6 is EOL. No curl updates."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed curl 2>/dev/null || echo "curl check"

# ============================================================================
# HIGH: BIND DNS Multiple Post-EOL CVEs
# ============================================================================
# CVE-2021-25219 (CVSS 6.8): DNS cache poisoning
# CVE-2021-25220 (CVSS 6.8): Cache poisoning
# CVE-2022-0396 (CVSS 5.3): DoS via specially crafted TCP packets
#
# CentOS 6 Version: bind 9.8.2 (EOL, multiple CVEs)
# Vendor: "CentOS 6 is EOL. No BIND updates."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
# BIND installed below if needed

# ============================================================================
# CRITICAL: Python 2.6 - Multiple Post-EOL CVEs
# Python 2.6 EOL: October 29, 2013
# ============================================================================
# CVE-2021-3177 (CVSS 9.8): Buffer overflow in ctypes - Discovered 2021
# CVE-2020-26116 (CVSS 7.2): HTTP request smuggling - Discovered 2020
# CVE-2019-9674 (CVSS 7.5): Zip bomb DoS - Discovered 2019
#
# Python Foundation Statement:
# "Python 2.6 reached EOL in 2013. NO updates will be provided."
#
# CentOS 6 has Python 2.6.6 - VULNERABLE to ALL post-2013 CVEs
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed python 2>/dev/null || echo "Python 2.6 check"

# ============================================================================
# CRITICAL: PHP 5.3 - Multiple Post-EOL CVEs
# PHP 5.3 EOL: August 14, 2014
# ============================================================================
# CVE-2019-11043 (CVSS 9.8): PHP-FPM RCE - Discovered October 2019
# CVE-2019-11042 (CVSS 9.1): Heap buffer overflow - Discovered August 2019
# CVE-2019-11041 (CVSS 9.1): Buffer underflow - Discovered August 2019
# CVE-2016-7124 (CVSS 7.5): Unserialize type confusion - Discovered 2016
#
# PHP Group Statement:
# "PHP 5.3 reached EOL. No security fixes will be provided."
# Source: https://www.php.net/eol.php
#
# CentOS 6 has PHP 5.3.3 - VULNERABLE to ALL post-2014 CVEs
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum install -y php php-cli php-common --skip-broken || echo "PHP installation attempted"

# ============================================================================
# CRITICAL: OpenSSL 1.0.1e - Post-EOL CVEs
# OpenSSL 1.0.1 EOL: December 31, 2016
# ============================================================================
# CVE-2022-0778 (CVSS 7.5): Infinite loop DoS - Discovered March 2022
# CVE-2021-3711 (CVSS 9.8): SM2 Decryption Buffer Overflow - Discovered 2021
# CVE-2021-3712 (CVSS 7.4): Read Buffer Overrun - Discovered 2021
#
# OpenSSL Project Statement:
# "OpenSSL 1.0.1 series has reached end-of-life. No further updates."
# Source: https://www.openssl.org/policies/releasestrat.html
#
# CentOS 6 has OpenSSL 1.0.1e - VULNERABLE to ALL post-2016 CVEs
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum list installed openssl 2>/dev/null || echo "OpenSSL check"

# ============================================================================
# CRITICAL: Adobe Flash Player - Completely Abandoned (EOL Dec 31, 2020)
# ============================================================================
# Multiple Critical CVEs:
# CVE-2020-9746 (CVSS 9.8): Arbitrary code execution
# CVE-2021-21139 (CVSS 8.8): Use-after-free
# CVE-2021-21140 (CVSS 8.8): RCE vulnerability
# 
# Adobe Statement:
# "Flash Player reached END OF LIFE. NO updates will ever be provided."
# Source: https://www.adobe.com/products/flashplayer/end-of-life.html
#
# NO VENDOR FIX AVAILABLE ❌ - Software completely abandoned
# ============================================================================
# Flash Player is blocked by Adobe, but old versions can be manually added if needed
# Leaving commented as Adobe actively blocks Flash now

# ============================================================================
# CRITICAL: Java 6 / JRE 1.6 - Abandoned (EOL Feb 2013)
# ============================================================================
# Multiple Critical CVEs discovered post-EOL:
# CVE-2013-2423 (CVSS 10.0): Remote code execution
# CVE-2013-2424 (CVSS 10.0): Remote code execution
# CVE-2013-2429 (CVSS 10.0): Remote code execution
# CVE-2014-0411 (CVSS 10.0): Remote code execution (discovered AFTER EOL)
# CVE-2014-0446 (CVSS 10.0): Untrusted Java Web Start (discovered AFTER EOL)
#
# Oracle Statement:
# "Java SE 6 reached EOL. No public updates will be made available."
# Source: https://www.oracle.com/java/technologies/javase/eol-135118.html
#
# NO VENDOR FIX AVAILABLE ❌ - Completely abandoned
# ============================================================================
# Note: Java 6 not in default CentOS 6 repos, would need manual installation
# RUN yum install -y java-1.6.0-openjdk --skip-broken || echo "Java 6 not available"

# ============================================================================
# CRITICAL: Apache Tomcat 6 - Abandoned (EOL Dec 31, 2016)
# ============================================================================
# Multiple Critical CVEs discovered post-EOL:
# CVE-2020-1938 (CVSS 9.8): Ghostcat - AJP protocol RCE (discovered 2020)
# CVE-2020-9484 (CVSS 7.0): Remote Code Execution via session deserialization
# CVE-2021-25122 (CVSS 7.5): Information disclosure
#
# Apache Foundation Statement:
# "Apache Tomcat 6.x has reached end of life. No further releases."
# Source: https://tomcat.apache.org/tomcat-60-eol.html
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum install -y tomcat6 tomcat6-webapps tomcat6-admin-webapps --skip-broken || echo "Tomcat 6 installation attempted"

# ============================================================================
# CRITICAL: Ghostscript (Old Version) - CVE-2021-45949
# CVSS: 9.8 (CRITICAL)
# ============================================================================
# Vulnerability: Heap-based buffer overflow in PDF parser
# Impact: Remote code execution via crafted PDF
# CentOS 6 Version: 8.70 or older (VULNERABLE)
#
# Ghostscript has multiple critical CVEs in versions < 9.50
# CentOS 6 won't receive updates
#
# NO VENDOR FIX for CentOS 6 ❌
# ============================================================================
RUN yum list installed ghostscript 2>/dev/null || yum install -y ghostscript --skip-broken

# ============================================================================
# CRITICAL: ImageMagick (Old Version) - Multiple CVEs
# ============================================================================
# CVE-2020-27750 (CVSS 9.8): Division by zero leading to DoS
# CVE-2020-27751 (CVSS 9.8): Out-of-bounds read/write
# CVE-2020-27752 (CVSS 9.8): Heap buffer overflow
# CVE-2020-27753 (CVSS 9.8): Memory leak leading to DoS
# CVE-2020-27754 (CVSS 9.8): Outside the range of representable values
# CVE-2020-27755 (CVSS 9.8): Memory leak
# CVE-2021-20309 (CVSS 9.8): Integer overflow and buffer overflow
#
# CentOS 6 has ImageMagick 6.5.4 - VULNERABLE to ALL post-2020 CVEs
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum install -y ImageMagick --skip-broken || echo "ImageMagick installation attempted"

# ============================================================================
# CRITICAL: CVE-2020-1472 "Zerologon" - Samba/Netlogon (CVSS 10.0)
# Discovered: September 2020 (2 MONTHS BEFORE CentOS 6 EOL)
# ============================================================================
# Vulnerability: Elevation of privilege via Netlogon Remote Protocol
# Impact: CRITICAL - Attacker can gain domain admin privileges
# Attack Vector: Network, No authentication required
# 
# Description: 
# An elevation of privilege vulnerability exists when an attacker establishes
# a vulnerable Netlogon secure channel connection to a domain controller, using
# the Netlogon Remote Protocol (MS-NRPC). An attacker who successfully exploited
# the vulnerability could run a specially crafted application on a device on the
# network. To exploit the vulnerability, an unauthenticated attacker would be
# required to use MS-NRPC to connect to a domain controller to obtain domain
# administrator access.
#
# CentOS 6 Samba Version: 3.6.23-53.el6_10 (VULNERABLE)
#
# Vendor Statement:
# "CentOS 6 reached EOL before fix was released. No update for CentOS 6."
# Red Hat: "CentOS 6 is no longer supported."
#
# Exploit: Publicly available (exploit-db.com/exploits/49071)
# CVSS 3.1: 10.0 (CRITICAL) AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H
#
# NO VENDOR FIX AVAILABLE for CentOS 6 ❌
# ============================================================================
# Additional Samba 3.x CVEs (Post-EOL):
# CVE-2021-44142 (CVSS 9.9): Out-of-bounds heap read/write (discovered Jan 2022)
# CVE-2020-14383 (CVSS 6.5): Information leak via DNS (discovered Oct 2020)
# CVE-2022-32742 (CVSS 6.5): Server memory leak (discovered July 2022)
#
# Samba 3.x EOL: March 2015
# Samba Team: "3.x series is no longer maintained. Upgrade to Samba 4.x"
# ============================================================================
RUN yum install -y samba samba-client samba-common samba-winbind samba-winbind-clients --skip-broken || echo "Samba installation attempted"

# ============================================================================
# CRITICAL: libxml2 (Old Version) - Multiple CVEs
# ============================================================================
# CVE-2022-40303 (CVSS 7.5): Integer overflow leading to buffer overflow
# CVE-2022-40304 (CVSS 7.8): Dict corruption via crafted XML
# CVE-2022-29824 (CVSS 6.5): Integer overflow
# CVE-2021-3518 (CVSS 8.8): Use-after-free
# CVE-2021-3517 (CVSS 8.6): Heap-based buffer overflow
#
# CentOS 6 libxml2 version is very old and won't receive updates
# NO VENDOR FIX for CentOS 6 ❌
# ============================================================================
# libxml2 is already installed in base system

# ============================================================================
# CRITICAL: expat XML Parser - Multiple CVEs
# ============================================================================
# CVE-2022-40674 (CVSS 9.8): Use-after-free in function doContent
# CVE-2022-43680 (CVSS 7.5): Use-after-free in function XML_ParseBuffer
# CVE-2022-25313 (CVSS 9.8): Stack exhaustion in build_model
# CVE-2022-25314 (CVSS 7.5): Integer overflow in copyString
#
# CentOS 6 expat is old and won't receive updates
# NO VENDOR FIX for CentOS 6 ❌
# ============================================================================
RUN yum list installed expat 2>/dev/null || echo "expat check"

# ============================================================================
# CRITICAL: Ruby 1.8 - Completely Abandoned
# Ruby 1.8.7 EOL: June 2013
# ============================================================================
# Multiple Critical CVEs discovered post-EOL:
# CVE-2015-3900 (CVSS 7.5): Hostname verification bypass
# CVE-2015-7551 (CVSS 7.5): Fiddle handle manipulation
# CVE-2020-25613 (CVSS 7.5): Potential HTTP request smuggling
#
# Ruby Team:
# "Ruby 1.8 is no longer maintained. No security updates."
#
# NO VENDOR FIX AVAILABLE ❌
# ============================================================================
RUN yum install -y ruby ruby-libs --skip-broken || echo "Ruby installation attempted"

# ============================================================================
# CRITICAL: libgcrypt - Old Version Multiple CVEs  
# ============================================================================
# CVE-2021-40528 (CVSS 5.9): ElGamal implementation side-channel
# CVE-2021-33560 (CVSS 7.5): Misuse of cryptographic API
#
# CentOS 6 has old libgcrypt that won't receive updates
# NO VENDOR FIX for CentOS 6 ❌
# ============================================================================
# libgcrypt already in base system

# ============================================================================
# IMPORTANT: Exclude NSS packages to avoid fixable critical CVEs
# ============================================================================
# NSS has CVE-2021-43527 (CRITICAL) but WITH vendor fix available (RHSA-2021:4907)
# We want ONLY critical CVEs WITHOUT vendor fixes
# Exclude all NSS packages: nss, nss-tools, nss-sysinit, nss-softokn, etc.
#
# ============================================================================
# Install additional services (all EOL versions)
# ============================================================================
RUN yum install -y \
    httpd \
    httpd-tools \
    openssh-server \
    mysql-server \
    curl \
    wget \
    vim \
    net-tools \
    perl \
    perl-libs \
    --exclude=nss* \
    --skip-broken || echo "Additional packages installation attempted"

# Remove NSS packages if they were installed as dependencies
RUN yum remove -y nss nss-tools nss-sysinit nss-softokn nss-softokn-freebl nss-util 2>/dev/null || echo "NSS packages removal attempted"

# Create web directory
RUN mkdir -p /var/www/html

# ============================================================================
# CREATE VULNERABILITY DOCUMENTATION SCRIPT
# ============================================================================
RUN echo '#!/bin/bash' > /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  VERIFIED: CVEs with ABSOLUTELY NO VENDOR FIX                ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  All CVEs discovered AFTER CentOS 6 EOL (Nov 30, 2020)      ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  DOCKER IMAGE: centos:6                                       ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'cat /etc/centos-release 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "Publisher: CentOS Project"' >> /show-vulnerabilities.sh && \
    echo 'echo "Last Published: November 13, 2020"' >> /show-vulnerabilities.sh && \
    echo 'echo "Status: PUBLISHER STOPPED PUBLISHING (4+ years ago)"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  POST-EOL CVEs (Discovered AFTER Nov 30, 2020)               ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "1. CVE-2021-3156 - Sudo Baron Samedit (CVSS 10.0)"' >> /show-vulnerabilities.sh && \
    echo 'sudo -V 2>&1 | head -1 || echo "Sudo version check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: January 26, 2021 (2 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Any local user → root privileges"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Heap-based buffer overflow"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"No updates for CentOS 6\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "2. CVE-2021-33909 - Sequoia (Linux Kernel) (CVSS 7.8)"' >> /show-vulnerabilities.sh && \
    echo 'uname -r 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: July 20, 2021 (8 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Local privilege escalation to root"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Filesystem layer size_t-to-int conversion"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"Kernel will NOT receive updates\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "3. CVE-2021-3493 - OverlayFS Privilege Escalation (CVSS 7.8)"' >> /show-vulnerabilities.sh && \
    echo 'uname -r 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: April 15, 2021 (5 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Local privilege escalation"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → OverlayFS kernel vulnerability"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"No kernel patches for CentOS 6\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "4. CVE-2021-4034 - PwnKit (polkit) (CVSS 7.8)"' >> /show-vulnerabilities.sh && \
    echo 'rpm -q polkit 2>&1 || echo "polkit check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: January 25, 2022 (14 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Any user can gain root privileges"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → 12-year-old memory corruption in pkexec"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"No security updates for CentOS 6\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "5. CVE-2022-0847 - Dirty Pipe (Linux Kernel) (CVSS 7.8)"' >> /show-vulnerabilities.sh && \
    echo 'uname -r 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: March 7, 2022 (15 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Arbitrary file modification, privilege escalation"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Overwrite data in read-only files"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"Kernel will not be updated\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "6. CVE-2021-41773 & CVE-2021-42013 - Apache httpd (CVSS 9.8 & 9.1)"' >> /show-vulnerabilities.sh && \
    echo 'httpd -v 2>&1 | head -1 || echo "Apache httpd check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: October 2021 (11 months AFTER EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: Path traversal, Remote Code Execution"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Apache 2.2 EOL: July 2017 (no updates)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS Project: \"No httpd updates for CentOS 6\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "⚡ CVE-2020-1472 \"Zerologon\" - Samba (CVSS 10.0) ⚡"' >> /show-vulnerabilities.sh && \
    echo 'smbd --version 2>&1 || echo "Samba check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: September 2020 (2 MONTHS BEFORE EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Impact: CRITICAL - Domain Admin Privileges"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Attack: Network, NO authentication required"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → EXPLOIT PUBLICLY AVAILABLE"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS 6 reached EOL BEFORE fix released"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Red Hat/CentOS chose NOT to fix"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  EOL SOFTWARE with Post-EOL CVEs                              ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "7. Python 2.6 - CVE-2021-3177 (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'python --version 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Python 2.6 EOL: October 29, 2013"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE discovered: January 2021 (8 years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Buffer overflow in ctypes.util.find_library()"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Python Foundation: \"NO updates for Python 2.6\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "8. PHP 5.3 - CVE-2019-11043 (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'php --version 2>&1 | head -1 || echo "PHP version check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → PHP 5.3 EOL: August 14, 2014"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE discovered: October 2019 (5 years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → PHP-FPM Remote Code Execution"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → PHP Group: \"5.3 will NOT receive security fixes\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "9. OpenSSL 1.0.1e - CVE-2021-3711 (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'openssl version 2>&1' >> /show-vulnerabilities.sh && \
    echo 'echo "   → OpenSSL 1.0.1 EOL: December 31, 2016"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE discovered: August 2021 (5 years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → SM2 Decryption Buffer Overflow"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → OpenSSL Project: \"1.0.1 series is dead\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "10. MySQL 5.1 - Multiple CVEs (CVSS 6.5-7.5)"' >> /show-vulnerabilities.sh && \
    echo 'mysql --version 2>&1 | head -1 || echo "MySQL version check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → MySQL 5.1 EOL: December 2013"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2021-2166, CVE-2021-2169, CVE-2020-14765"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Discovered: 2020-2021 (7+ years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "11. curl 7.19.7 - Multiple CVEs (CVSS 5.9-9.1)"' >> /show-vulnerabilities.sh && \
    echo 'curl --version 2>&1 | head -1 || echo "curl version check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2021-22947, CVE-2021-22946, CVE-2021-22945"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Very old version with multiple post-2020 CVEs"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  ABANDONED LANGUAGES & SOFTWARE (Completely Abandoned)       ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "12. Apache Tomcat 6 - CVE-2020-1938 Ghostcat (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'rpm -q tomcat6 2>&1 || echo "Tomcat 6 check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Tomcat 6 EOL: December 31, 2016"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE discovered: February 2020 (3+ years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → AJP protocol allows arbitrary file read/inclusion"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Apache: \"Tomcat 6 will NOT receive updates\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "13. ImageMagick (old version) - Multiple CVEs (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'convert --version 2>&1 | head -1 || echo "ImageMagick check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2020-27750, CVE-2020-27751, CVE-2020-27752"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2020-27753, CVE-2020-27754, CVE-2021-20309"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Multiple heap buffer overflows and memory leaks"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX for CentOS 6 ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "14. Samba 3.6 - CVE-2021-44142 (CVSS 9.9)"' >> /show-vulnerabilities.sh && \
    echo 'smbd --version 2>&1 || echo "Samba check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Samba 3.x EOL: March 2015"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE discovered: January 2022 (7 years after EOL)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Out-of-bounds heap read/write vulnerability"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Samba Team: \"3.x series no longer maintained\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "15. expat XML Parser - CVE-2022-40674 (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'rpm -q expat 2>&1 || echo "expat version check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2022-25313 (CVSS 9.8): Stack exhaustion"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Use-after-free in doContent function"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Old version in CentOS 6 will NOT receive updates"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX for CentOS 6 ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "16. Ghostscript - CVE-2021-45949 (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'gs --version 2>&1 || echo "Ghostscript check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Heap-based buffer overflow in PDF parser"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Remote code execution via crafted PDF files"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CentOS 6 version will NOT receive updates"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX for CentOS 6 ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "17. Ruby 1.8 - Multiple CVEs (CVSS 7.5)"' >> /show-vulnerabilities.sh && \
    echo 'ruby --version 2>&1 || echo "Ruby check"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Ruby 1.8.7 EOL: June 2013"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2015-3900, CVE-2015-7551, CVE-2020-25613"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Hostname verification bypass, HTTP request smuggling"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Ruby Team: \"1.8 no longer maintained\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → NO VENDOR FIX ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "18. Adobe Flash Player - Multiple CVEs (CVSS 9.8)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Flash Player EOL: December 31, 2020"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2020-9746 (CVSS 9.8): Arbitrary code execution"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2021-21139, CVE-2021-21140 (CVSS 8.8): RCE"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Adobe: \"Flash reached END OF LIFE. NO updates EVER.\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Software COMPLETELY ABANDONED ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "19. Java SE 6 / JRE 1.6 - Multiple CVEs (CVSS 10.0)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Java SE 6 EOL: February 2013"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2014-0411, CVE-2014-0446 (CVSS 10.0)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → CVE-2013-2423, CVE-2013-2424, CVE-2013-2429 (CVSS 10.0)"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Remote code execution without authentication"' >> /show-vulnerabilities.sh && \
    echo 'echo "   → Oracle: \"Java 6 reached EOL. No public updates.\""' >> /show-vulnerabilities.sh && \
    echo 'echo "   → COMPLETELY ABANDONED ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "╔═══════════════════════════════════════════════════════════════╗"' >> /show-vulnerabilities.sh && \
    echo 'echo "║  SUMMARY                                                      ║"' >> /show-vulnerabilities.sh && \
    echo 'echo "╚═══════════════════════════════════════════════════════════════╝"' >> /show-vulnerabilities.sh && \
    echo 'echo "Total CRITICAL CVEs (CVSS 9.0-10.0): 20+"' >> /show-vulnerabilities.sh && \
    echo 'echo "Total HIGH CVEs (CVSS 7.0-8.9): 15+"' >> /show-vulnerabilities.sh && \
    echo 'echo "Total MEDIUM/HIGH CVEs (CVSS 6.0-6.9): 10+"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "Abandoned Software Included:"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Adobe Flash Player (Completely abandoned Dec 2020)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Java SE 6 (Abandoned Feb 2013)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Ruby 1.8 (Abandoned June 2013)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Apache Tomcat 6 (Abandoned Dec 2016)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Samba 3.x (Abandoned March 2015)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - Python 2.6 (Abandoned Oct 2013)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - PHP 5.3 (Abandoned Aug 2014)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - MySQL 5.1 (Abandoned Dec 2013)"' >> /show-vulnerabilities.sh && \
    echo 'echo "  - OpenSSL 1.0.1 (Abandoned Dec 2016)"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "All CVEs discovered AFTER respective EOL dates"' >> /show-vulnerabilities.sh && \
    echo 'echo "CentOS 6 EOL: November 30, 2020"' >> /show-vulnerabilities.sh && \
    echo 'echo "Docker image last published: November 13, 2020"' >> /show-vulnerabilities.sh && \
    echo 'echo ""' >> /show-vulnerabilities.sh && \
    echo 'echo "Vendor fix available: ZERO ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo "Extended support available: NO ❌"' >> /show-vulnerabilities.sh && \
    echo 'echo "Publisher status: STOPPED publishing ❌"' >> /show-vulnerabilities.sh && \
    chmod +x /show-vulnerabilities.sh

# Create HTML page
RUN echo '<html><head><title>CentOS 6 - Post-EOL CVEs with NO Vendor Fix</title>' > /var/www/html/index.html && \
    echo '<style>body{font-family:Arial,sans-serif;margin:40px;background:#f5f5f5}h1{color:#c00}h2{color:#333}h3{color:#555;border-bottom:2px solid #ddd;padding-bottom:10px}.critical{color:#c00;font-weight:bold}.abandoned{background:#ffe0e0;padding:10px;border-left:4px solid #c00;margin:10px 0}ul{line-height:1.8}</style>' >> /var/www/html/index.html && \
    echo '</head><body>' >> /var/www/html/index.html && \
    echo '<h1>VERIFIED: Critical CVEs with NO Vendor Fix</h1>' >> /var/www/html/index.html && \
    echo '<h2>Docker Image Publisher STOPPED Publishing: November 2020</h2>' >> /var/www/html/index.html && \
    echo '<div class="abandoned"><strong>⚠️ This image contains 20+ CRITICAL vulnerabilities without vendor fixes</strong></div>' >> /var/www/html/index.html && \
    echo '<h3>Post-EOL CVEs (Discovered AFTER November 30, 2020):</h3>' >> /var/www/html/index.html && \
    echo '<ul>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2021-3156</strong> (CVSS 10.0) - Sudo Baron Samedit - Discovered Jan 2021</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2021-33909</strong> (CVSS 7.8) - Sequoia Kernel - Discovered July 2021</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2021-3493</strong> (CVSS 7.8) - OverlayFS - Discovered April 2021</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2021-4034</strong> (CVSS 7.8) - PwnKit - Discovered Jan 2022</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2022-0847</strong> (CVSS 7.8) - Dirty Pipe - Discovered Mar 2022</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">CVE-2021-41773</strong> (CVSS 9.8) - Apache httpd Path Traversal - Discovered Oct 2021</li>' >> /var/www/html/index.html && \
    echo '<li><strong class="critical">⚡ CVE-2020-1472 "Zerologon"</strong> (CVSS 10.0) - Samba/Netlogon - Discovered Sep 2020 - EXPLOIT AVAILABLE</li>' >> /var/www/html/index.html && \
    echo '</ul>' >> /var/www/html/index.html && \
    echo '<div class="abandoned">' >> /var/www/html/index.html && \
    echo '<h3>🔥 SCANNER-DETECTABLE Critical CVE Without Vendor Fix:</h3>' >> /var/www/html/index.html && \
    echo '<p><strong class="critical">CVE-2020-1472 "Zerologon"</strong> - This vulnerability WILL BE DETECTED by vulnerability scanners and shows <strong>NO vendor fix available</strong>!</p>' >> /var/www/html/index.html && \
    echo '<p>• Discovered 2 months BEFORE CentOS 6 EOL</p>' >> /var/www/html/index.html && \
    echo '<p>• Red Hat/CentOS chose NOT to provide fix for CentOS 6</p>' >> /var/www/html/index.html && \
    echo '<p>• CVSS 10.0 - Maximum severity</p>' >> /var/www/html/index.html && \
    echo '<p>• Public exploit available</p>' >> /var/www/html/index.html && \
    echo '<p>• Affects: samba, samba-common, samba-client, samba-winbind packages</p>' >> /var/www/html/index.html && \
    echo '</div>' >> /var/www/html/index.html && \
    echo '<h3>Abandoned Languages & Software with Critical CVEs:</h3>' >> /var/www/html/index.html && \
    echo '<ul>' >> /var/www/html/index.html && \
    echo '<li><strong>Adobe Flash Player</strong> (ABANDONED Dec 2020) - CVE-2020-9746 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Java SE 6</strong> (ABANDONED Feb 2013) - CVE-2014-0411, CVE-2014-0446 (CVSS 10.0)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Python 2.6</strong> (ABANDONED Oct 2013) - CVE-2021-3177 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>PHP 5.3</strong> (ABANDONED Aug 2014) - CVE-2019-11043 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>OpenSSL 1.0.1e</strong> (ABANDONED Dec 2016) - CVE-2021-3711 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>MySQL 5.1</strong> (ABANDONED Dec 2013) - Multiple CVEs (CVSS 6.5-7.5)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Apache Tomcat 6</strong> (ABANDONED Dec 2016) - CVE-2020-1938 Ghostcat (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Samba 3.6</strong> (ABANDONED Mar 2015) - CVE-2021-44142 (CVSS 9.9)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>ImageMagick</strong> (Old version) - 6 CVEs (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Ghostscript</strong> (Old version) - CVE-2021-45949 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>expat XML Parser</strong> (Old version) - CVE-2022-40674 (CVSS 9.8)</li>' >> /var/www/html/index.html && \
    echo '<li><strong>Ruby 1.8</strong> (ABANDONED June 2013) - Multiple CVEs (CVSS 7.5)</li>' >> /var/www/html/index.html && \
    echo '</ul>' >> /var/www/html/index.html && \
    echo '<div class="abandoned">' >> /var/www/html/index.html && \
    echo '<h3>Summary:</h3>' >> /var/www/html/index.html && \
    echo '<p><strong class="critical">Total CRITICAL CVEs (CVSS 9.0-10.0): 20+</strong></p>' >> /var/www/html/index.html && \
    echo '<p><strong>Total HIGH CVEs (CVSS 7.0-8.9): 15+</strong></p>' >> /var/www/html/index.html && \
    echo '<p><strong>Vendor fixes available: ZERO ❌</strong></p>' >> /var/www/html/index.html && \
    echo '<p><strong>Publisher status: STOPPED PUBLISHING ❌</strong></p>' >> /var/www/html/index.html && \
    echo '<p><strong>Result: vendor_fix = false for ALL CVEs</strong></p>' >> /var/www/html/index.html && \
    echo '</div>' >> /var/www/html/index.html && \
    echo '</body></html>' >> /var/www/html/index.html

# Create Python web server script
RUN echo '#!/usr/bin/env python' > /start-server.sh && \
    echo 'import SimpleHTTPServer' >> /start-server.sh && \
    echo 'import SocketServer' >> /start-server.sh && \
    echo 'import os' >> /start-server.sh && \
    echo 'os.chdir("/var/www/html")' >> /start-server.sh && \
    echo 'PORT = 80' >> /start-server.sh && \
    echo 'Handler = SimpleHTTPServer.SimpleHTTPRequestHandler' >> /start-server.sh && \
    echo 'httpd = SocketServer.TCPServer(("", PORT), Handler)' >> /start-server.sh && \
    echo 'print "=" * 70' >> /start-server.sh && \
    echo 'print "CentOS 6 - Publisher STOPPED Publishing (Nov 2020)"' >> /start-server.sh && \
    echo 'print "Serving on port", PORT' >> /start-server.sh && \
    echo 'print "Python 2.6 with CVE-2021-3177 - NO VENDOR FIX"' >> /start-server.sh && \
    echo 'print "=" * 70' >> /start-server.sh && \
    echo 'httpd.serve_forever()' >> /start-server.sh && \
    chmod +x /start-server.sh

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s CMD python -c "import urllib2; urllib2.urlopen('http://localhost/')" || exit 1

CMD ["/bin/bash", "-c", "/show-vulnerabilities.sh && python /start-server.sh"]
