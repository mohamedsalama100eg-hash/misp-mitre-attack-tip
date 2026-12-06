# Playbook 1: Phishing

**ATT&CK:** T1566 Phishing (Initial Access)

## Detection
- Splunk alert on proxy or DNS logs matching a phishing domain or IP from MISP.
- User report of a suspicious email.

## Analysis
- Identify the user and source host.
- Check whether credentials were entered or an attachment was opened.
- Search mail and proxy logs for other recipients or visitors of the same URL.
- Enrich the indicator in MISP.

## Containment
- Block the domain and IP on the firewall and proxy.
- Remove the email from all mailboxes.
- Reset the user's credentials and revoke active sessions.
- Isolate the host if a payload was opened.

## Recovery and follow-up
- Add new indicators to MISP and share them.
- Run user awareness training and document the incident.
