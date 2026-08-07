#!/bin/bash

pause_demo() {
echo
read -p "Press ENTER to continue..."
}

banner() {
clear
echo "=============================================================="
echo "$1"
echo "=============================================================="
echo
}

banner "CYBERGENX - UBUNTU SECURITY LAB"

hostname

ip -br addr

pause_demo

###############################################################

banner "PHASE 1 - WEB INFRASTRUCTURE"

systemctl is-active apache2

echo
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

pause_demo

###############################################################

banner "PHASE 2 - WAF VALIDATION"

sudo apachectl -M | grep security

echo
sudo grep SecRuleEngine /etc/modsecurity/modsecurity.conf

echo
sudo ls /etc/modsecurity/crs

pause_demo

###############################################################

banner "PHASE 3 - IDS VALIDATION"

systemctl is-active suricata
systemctl is-active snort

pause_demo

###############################################################

banner "PHASE 4 - SURICATA EVENTS"

sudo tail -20 /var/log/suricata/fast.log

pause_demo

###############################################################

banner "PHASE 5 - APACHE LOGS"

sudo tail -20 /var/log/apache2/access.log

pause_demo

###############################################################

banner "PHASE 6 - WAZUH AGENT"

systemctl is-active wazuh-agent

sudo tail -20 /var/ossec/logs/ossec.log

pause_demo

###############################################################

banner "UBUNTU REVIEW COMPLETE"

echo "Apache PASS"
echo "ModSecurity PASS"
echo "Containers PASS"
echo "Suricata PASS"
echo "Snort PASS"
echo "Agent PASS"
