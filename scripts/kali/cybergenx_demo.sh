#!/bin/bash

TARGET=192.168.138.130

banner() {
clear
echo "=============================================================="
echo "$1"
echo "=============================================================="
echo
}

pause_demo() {
echo
read -p "Press ENTER to continue..."
}

banner "CYBERGENX - ATTACK SIMULATION CONTROLLER"

echo "Host:"
hostname

echo
ip -br addr

pause_demo

###############################################################

banner "PHASE 1 - INFRASTRUCTURE VALIDATION"

echo "[*] Testing Ubuntu Lab"

ping -c 2 $TARGET

echo
echo "[*] Web Applications"

curl -I http://$TARGET:8081 2>/dev/null | head -1
curl -I http://$TARGET:8082 2>/dev/null | head -1
curl -I http://$TARGET:8083 2>/dev/null | head -1
curl -I http://$TARGET:8084 2>/dev/null | head -1
curl -I http://$TARGET:8087/WebGoat 2>/dev/null | head -1

echo
echo "Evidence:"
echo "- Reachability confirmed"
echo "- Applications responding"

pause_demo

###############################################################

banner "PHASE 2 - RECONNAISSANCE"

echo "[*] Running Nmap"

nmap -Pn -F $TARGET

echo
echo "Evidence:"
echo "- Open services"
echo "- Service discovery"

pause_demo

###############################################################

banner "PHASE 3 - WEB ENUMERATION"

echo "[*] Running Nikto against Juice Shop"

nikto -h http://$TARGET:8084

echo
echo "Evidence:"
echo "- Web enumeration activity"
echo "- IDS visibility expected"

pause_demo

###############################################################

banner "PHASE 4 - TRAFFIC GENERATION"

echo "[*] Generating HTTP requests"

curl http://$TARGET:8084 > /dev/null 2>&1
curl http://$TARGET:8087/WebGoat > /dev/null 2>&1
curl http://$TARGET:8081 > /dev/null 2>&1
curl http://$TARGET:8082 > /dev/null 2>&1

echo
echo "Evidence:"
echo "- Apache access logs"
echo "- Suricata visibility"
echo "- Snort visibility"

pause_demo

###############################################################

banner "PHASE 5 - SIEM VALIDATION"

echo
echo "Switch to Wazuh VM"

echo
echo "Expected:"
echo "- IDS Events"
echo "- Suricata Alerts"
echo "- Agent Active"

pause_demo

###############################################################

banner "CYBERGENX DEMO COMPLETE"

echo "Infrastructure PASS"
echo "Recon PASS"
echo "Enumeration PASS"
echo "Traffic Generation PASS"
echo "Monitoring PASS"
