Threat Intelligence and Response Using MISP and MITRE ATT&CK

A home-lab project that builds a small Threat Intelligence Platform (TIP) with **MISP**, maps its intelligence to **MITRE ATT&CK**, and integrates it with **Splunk Enterprise** to detect simulated attacks and drive response playbooks.

> Video walkthrough: **[https://youtu.be/IcAF734Y4kI]**

## Idea

| Question | Tool |
|---|---|
| Who or what is threatening us? | MISP (IOCs, feeds, events) |
| How do they attack? | MITRE ATT&CK (tactics and techniques) |
| How do we detect and respond? | Splunk + response playbooks |

## Architecture

A single Ubuntu Server 22.04 VM hosts both MISP and Splunk Enterprise.


Public OSINT feeds --> MISP (events, IOCs, ATT&CK galaxies)
                          |  IOC export (CSV lookup)
                          v
Proxy logs ----------> Splunk --> lookup match --> Alert "MISP IOC Match" --> Playbooks


## What was built

1. **MISP setup**: installed with the official 2.4 "INSTALL.sh", updated Galaxies, Taxonomies, Warninglists and Object Templates, enabled OSINT feeds (e.g. CIRCL OSINT).
2. **Critical IOC handling**: events tagged "critical-ioc" with Threat Level High.
3. **ATT&CK mapping**: Attack Pattern galaxy clusters attached to events (see table below).
4. **Use cases and playbooks**: phishing, malware infection, ransomware (playbooks/).
5. **SIEM integration**: MISP IOCs loaded into Splunk as a lookup; a detection search and a scheduled alert match them against logs (splunk/).
6. **Simulation**: generated proxy logs containing both benign traffic and IOC hits (scripts/).

## IOC to ATT&CK mapping

The indicators are simulated. IPs come from RFC 5737 documentation ranges and domains use the reserved .example suffix, so nothing malicious is contacted.

| IOC | Type | MISP event | ATT&CK technique |
|---|---|---|---|
| 203.0.113.45 | ip-dst | Phishing Campaign | T1566 Phishing |
| secure-login-update.example | domain | Phishing Campaign | T1566 Phishing |
| files-sync-cdn.example | domain | Malware Delivery | T1204 User Execution |
| 198.51.100.77 | ip-dst | Ransomware C2 | T1486 Data Encrypted for Impact |

## Repository layout


lookups/misp_iocs.csv           IOC lookup used by Splunk
scripts/generate_fake_logs.sh   creates the simulated proxy log
splunk/detection_search.spl     detection search
splunk/alert_config.md          alert settings
playbooks/                      phishing, malware, ransomware playbooks
screenshots/                    evidence screenshots
docs/                           project report and slides (add exports here)

## Reproduce the detection

1. Copy lookups/misp_iocs.csv to /opt/splunk/etc/apps/search/lookups/ (or upload it under Settings, Lookups).
2. Run bash scripts/generate_fake_logs.sh, then in Splunk Web use Settings, Add Data, Monitor to index "/tmp/fake_proxy.log" with sourcetype "fake_proxy", index "main".
3. Run the search in "splunk/detection_search.spl" (time range: All time). Two events match: "omar" (phishing, T1566) and "ahmed" (ransomware C2, T1486).
4. Save it as an alert using "splunk/alert_config.md".

## Limitations

The IOCs and logs are simulated, and MISP data reaches Splunk through an exported lookup file. In production this would be automated, for example through the MISP API with a scheduled sync or a dedicated Splunk app.

## Author

Mohamed
