#!/bin/bash
# Enterprise Ceph Installation Script (Release: Squid)
# Requirements: Run as root or with sudo privileges on Admin Node

CEPH_RELEASE="19.2.2"
MON_IP=$1

# ตรวจสอบการป้อนค่า Monitor IP
if [ -z "$MON_IP" ]; then
  echo "Error: Please provide the Monitor IP address."
  echo "Usage: curl -s <RAW_GIT_URL> | bash -s -- <MON_IP>"
  exit 1
fi

echo "=== Starting CephADM Deployment (Release: Squid) ==="

# 1. Download CephADM executable
echo "[1/4] Downloading cephadm..."
curl --silent --remote-name --location https://download.ceph.com/rpm-${CEPH_RELEASE}/el9/noarch/cephadm
chmod +x cephadm
mv cephadm /usr/local/sbin/

# 2. Add Ceph repository
echo "[2/4] Adding Ceph repository for release: squid..."
cephadm add-repo --release squid

# 3. Install ceph-common toolkit
echo "[3/4] Installing ceph-common..."
cephadm install ceph-common

# 4. Bootstrap the cluster
echo "[4/4] Bootstrapping Ceph cluster on IP: $MON_IP..."
cephadm bootstrap --mon-ip $MON_IP --initial-dashboard-user admin --initial-dashboard-password admin

echo "=== Ceph Bootstrap Completed Successfully ==="
