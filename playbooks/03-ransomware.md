# Playbook 3: Ransomware

**ATT&CK:** T1486 Data Encrypted for Impact (preceded by T1204 and T1059)

## Detection
- Splunk alert on contact with a known ransomware C2 address.
- Mass file modification or a ransom note on an endpoint.

## Analysis
- Identify patient zero and the extent of encryption.
- Determine the ransomware family from indicators.
- Check for credential theft and lateral movement.

## Containment
- Disconnect affected hosts immediately.
- Block C2 indicators and disable compromised accounts.
- Protect and verify backups.

## Recovery and follow-up
- Restore from clean backups and rebuild affected systems.
- Report the incident and share indicators through MISP.
