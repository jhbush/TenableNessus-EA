#!/bin/sh
# Check Nessus Agent Management Server
if [ -e /Library/NessusAgent/run/sbin/nessuscli ]; then
	NessusAgentServer=$(/Library/NessusAgent/run/sbin/nessuscli fix --secure --list | grep ms_server_ip | cut -d ':' -f2 | xargs)
	echo "<result>$NessusAgentServer</result>"
else
	echo "<result>Not Installed</result>"
fi

exit 0