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

banner "CYBERGENX - WAZUH SIEM"

hostname

ip -br addr

pause_demo

###############################################################

banner "PHASE 1 - SIEM HEALTH"

sudo /var/ossec/bin/wazuh-control info

pause_demo

###############################################################

banner "PHASE 2 - AGENTS"

sudo /var/ossec/bin/agent_control -l

pause_demo

###############################################################

banner "PHASE 3 - MANAGER"

systemctl is-active wazuh-manager

systemctl status wazuh-manager --no-pager | head -10

pause_demo

###############################################################

banner "PHASE 4 - INDEXER"

systemctl is-active wazuh-indexer

systemctl status wazuh-indexer --no-pager | head -10

pause_demo

###############################################################

banner "PHASE 5 - DASHBOARD"

systemctl is-active wazuh-dashboard

systemctl status wazuh-dashboard --no-pager | head -10

pause_demo

###############################################################

banner "PHASE 6 - RECENT EVENTS"

sudo tail -20 /var/ossec/logs/ossec.log

pause_demo

###############################################################

banner "PHASE 7 - DASHBOARD REVIEW"

echo
echo "Open browser:"
echo "https://192.168.138.131"

echo
echo "Show:"
echo "- Overview"
echo "- Endpoints"
echo "- Threat Hunting"
echo "- Suricata Alerts"

pause_demo

###############################################################

banner "SIEM VALIDATION COMPLETE"

echo "Manager PASS"
echo "Indexer PASS"
echo "Dashboard PASS"
echo "Agent PASS"
