# Incident Triage and Escalation Playbook

**Author:** James Jordon  
**Course:** Cisco CCNA Security, CYBR 2102-C535, Autumn 2026  
**Knowledge area:** Organizational Security  
**Skills:** incident triage, evidence handling, endpoint and log analysis, threat-intelligence validation, escalation, and technical communication  
**Crosscutting concepts:** Risk, Adversarial Thinking, Systems Thinking, Ethics, and Responsible AI  
**Updated:** December 9, 2026  
**Status:** Final Draft v3.0
## Purpose and scope

I built this playbook to explain how I would move from a suspicious finding to a supported decision throughout a SOC analysis scenario such as Warzone RAT (AveMaria) trojan, Wireshark analysis, and Splunk lab. My Warzone RAT research showed me how much more evidence I would need beyond a malware name or hash. What changed as I worked through the course was the depth of that investigation: preserving volatile evidence, checking the approved systems, and explaining what the records actually support.

The procedure applies to assigned endpoint alerts, suspicious files, and related network or access activity. My supervisor would define the systems, accounts, time window, and actions within my scope. I would follow the organization's incident-response plan and any authority already delegated to my role.

This artifact records that method and my learning of incident response parameters and plans typically used in the SOC environment. It does not claim that I collected new incident evidence, investigated a real client, or completed the separate Week 8 labs that were removed from the roster.

## Roles and authority

| Role | Responsibility | Approval boundary |
| --- | --- | --- |
| Assigned analyst | Validate the finding, review permitted evidence, record alternatives, and recommend next steps. | Work within the assigned systems and delegated procedures. Ask for an explicit scope change before investigating additional systems. |
| Supervisor or designated incident lead | Confirm ownership, set priority, approve scope changes, and coordinate response. | Approve or delegate containment and recovery decisions under the response plan. |
| Endpoint, identity, or network administrator | Perform approved collection or changes and report the results. | A recommendation from the analyst is not authorization by itself. |
| Privacy/legal or other designated specialist | Assess exposure, reporting obligations, and specialist questions when referred by the lead. | The analyst supplies technical facts; the appropriate role makes the required legal or reporting decisions. |

## Ordered triage procedure

This table is also the process map. Each step identifies its input, the work to perform, the record to keep, and its owner. Urgent risk goes to the incident lead immediately; evidence collection should not unnecessarily delay an authorized protective action.

| Step | Input | Action | Evidence recorded | Owner |
| --- | --- | --- | --- | --- |
| **1. Confirm the assignment** | Alert, ticket, or suspicious indicator. | Confirm the assigned host, accounts, time window/time zone, permitted tools, and response authority. Identify the receiving supervisor. | Case ID, alert/source ID, assigned scope, authorizing role, current owner, and limits. | Analyst; supervisor confirms scope. |
| **2. Validate the lead** | Original alert and any existing threat report. | Check the full indicator, source, report/access dates, and recorded security action. Separate a reputation match from evidence of local execution. | Indicator, report reference/date, alert time, host, file path, reported action, and confidence. | Analyst. |
| **3. Preserve volatile evidence** | Approved access to a running endpoint or supplied live-state records. | Prioritize relevant RAM, processes, logged-in users, and active connections under the approved collection procedure. Arrange memory acquisition with qualified staff when needed. Record collection changes and coordinate any urgent containment with the lead. | Tool/version, commands or collection method, start/end times, time zone, collector, image/output identifier, integrity hash, and secure original location. | Authorized collector; analyst documents and reviews. |
| **4. Compare endpoint records** | Supplied or approved file, process, antivirus/EDR, and event records. | Use assigned Splunk views, Windows Event Viewer, or approved endpoint tools. Match file identity, host, process/parent identifiers, command lines, and security-action times. Review relevant persistence and protection changes. | Evidence IDs, exact event locators, file hashes/paths, process relationships, timestamps, action/outcome, and gaps. | Analyst; endpoint specialist assists where necessary. |
| **5. Check network and access activity** | Approved DNS, firewall, proxy, authentication, remote-access logs, and packet captures. | Filter to the case window. Compare connections and logins with the endpoint timeline. Use Wireshark for supplied captures. Request approval before extending the case to other systems. | Source/destination, ports, protocol, connection/action outcome, accounts, time zone, process link when available, and query/filter. | Analyst; relevant administrator supplies authorized records. |
| **6. Test the explanations** | Correlated records, threat behavior, and expected activity. | Build a timeline. Compare malicious and legitimate explanations, check logging gaps, and identify the next record that could change the decision. | Observation-to-claim mapping, alternatives, confidence, missing evidence, and next check. | Analyst. |
| **7. Decide and hand off** | Supported findings and the decision table below. | Continue within scope, escalate with a clear request, or recommend closure. Record proposed, authorized, performed, and verified actions separately. Confirm receipt when transferring ownership. | Decision/rationale, evidence references, proposed action, approval, receiving owner, acceptance status, and next update. | Analyst recommends; designated lead decides where required. |
| **8. Verify the outcome and improve the record** | Additional evidence, approved response results, or a closure recommendation. | Check the outcome against the original finding. Record remaining risk and any reopening trigger. Update the procedure when a lesson changes how the work should be done. | Verification record, final disposition, approving role, unresolved limits, and revision. | Analyst and designated decision owner. |

For each source I would retain the original, keep analysis in a separate working copy, and record who collected it and how. Live collection changes a running system, including memory; it is not a way to preserve a perfectly untouched state. My collection plan would account for that. See [NIST's forensic guidance, Sections 3.1 and 5.2.1](https://csrc.nist.gov/pubs/sp/800/86/final).

### How I would use MITRE ATT&CK

I would use reported behavior to decide what evidence to check next. For a Warzone RAT lead, [MITRE ATT&CK S0670](https://attack.mitre.org/software/S0670/) identifies useful leads such as startup persistence (T1547.001), PowerShell activity (T1059.001), and access to browser credentials (T1555.003). Specifically, I would focus on all Command-and-control (C2) traffic for suspicious outbound DNS traffic, unusual execution of processes, unauthorized modifications to the registry, or credential access changes. I would check the responsible process, account, time, and expected administrative activity before judging a finding. These behaviors do not identify a malware family by themselves.

## Decision table: investigate, escalate, or close

| Decision | Conditions | What I would do | Approval and stopping point |
| --- | --- | --- | --- |
| **Investigate within scope** | The finding is relevant, evidence is incomplete, and the next check falls within my assignment. | Preserve available records, test the alternatives, and identify the next useful evidence. | Stay within delegated read/collection authority. Missing evidence does not justify a clean bill of health. |
| **Escalate for evidence or expertise** | The next check needs additional systems, specialist skills, or access I do not have; or uncertainty could materially affect the response. | Send a referenced handoff naming what is known, missing, and requested. | The supervisor approves any expanded scope and assigns the appropriate receiving role. |
| **Escalate promptly for response** | Corroborated malicious execution, ongoing suspicious access, possible continuing data loss, or a failed control creates a credible active risk. | Notify the lead, preserve what is practical, and recommend a proportionate response. | Follow the incident plan and any delegated emergency authority. Isolation, blocking, or account changes are recorded as performed only after they occur. |
| **Recommend closure with a supported explanation** | Relevant checks support legitimate/expected activity, or the assigned investigative question has been resolved. | Record the explanation, sources, residual uncertainty, and a reopening trigger. | The role designated by policy approves closure. An unresolved incident is not closed merely because this analyst's work is finished. |
| **Record an evidence-limited disposition** | Records needed to settle the question are unavailable. | Explain the limit, notify the lead, and record whether the case is pending, transferred, or administratively closed. | The lead records the disposition and any accepted risk. Do not describe missing evidence as proof that no compromise occurred. |

## Reusable handoff template

```text
Case ID / title:
Prepared by / current owner:
Date, time, and time zone:
Assigned scope / authorization reference:
Reason for handoff and urgency:

Supported observations:
- Evidence ID / exact record locator / time / observation:
- Evidence ID / exact record locator / time / observation:

Assessment and confidence:
Alternative explanation:
Unknowns and visibility gaps:

Actions performed / by whom / when / evidence:
Proposed next action and reason:
Authorization needed / approving role:
Proposed receiving owner:
Recipient acceptance / time, or pending:
Next update or reopening trigger:
Private evidence location and handling restrictions:
```

If I had no record of an action being performed, I would say so. Integrity within my position is tantamount. I would keep a proposed receiving role separate from a confirmed transfer of ownership.

## Original invented practice example

**All observations, times, and system labels below are invented for this artifact.** PRACTICE-ART3-01 is separate from my course cases, the private AI teaching example, and the Warzone indicator research. It is a reasoning exercise; no endpoint was scanned or isolated to produce it.

**Context:** TRAIN-WS-07, December 1, 2026, 09:10–09:15 Eastern Standard Time. These are synthetic record times.

| ID | Invented observation | What it supports / next question |
| --- | --- | --- |
| P-01 | At 09:10, antivirus records quarantining a downloaded file labeled SAMPLE-A. | A quarantine action was recorded. Did that file execute beforehand? |
| P-02 | At 09:12, a process snapshot lists updater.exe in a user-writable temporary directory, PID 2140. No file hash was recorded. | A process was running. Is its file the same as SAMPLE-A, a different file, or an expected updater? |
| P-03 | At 09:13, a connection record associates PID 2140 with outbound traffic to an unfamiliar destination. The snapshot includes the process start context, but no payload content. | The process had a connection. The destination and purpose still need verification. |
| P-04 | At 09:15, the change calendar shows scheduled updater maintenance, but the entry does not identify this file or process. | There is a possible legitimate explanation. The maintenance owner must corroborate the exact activity. |

**My decision:** I would continue the permitted checks and escalate an evidence request to the supervisor. I would request the process image hash, parent/creation record, antivirus timing, and confirmation from the maintenance owner. The records have not yet connected the running process to the quarantined file. I would ask about preserving available volatile evidence and follow the lead's response decision if active risk became apparent.

**Example handoff:**

> Antivirus recorded a quarantine action on TRAIN-WS-07, but I cannot yet tell whether the running updater is the same file. P-02 and P-03 show a process and its connection; P-04 gives a possible maintenance explanation. I recommend checking the process hash, creation record, and maintenance authorization before deciding what happened. I would need my supervisor to authorize additional collection or response changes. No isolation, cleanup, or accepted transfer of this practice case is recorded.

## Incident-response guidance

I use the course's lifecycle labels to organize the work: preparation; detection and analysis; containment, eradication and recovery; and post-incident activity. [NIST SP 800-61 Rev. 3, Section 2.1](https://csrc.nist.gov/pubs/sp/800/61/r3/final) connects incident response with CSF 2.0. I use that guidance to connect preparation, detection, response, recovery, and improvement rather than treating an investigation as a single scan.

For evidence and response records, the same publication's RS.AN-06 and RS.AN-07 outcomes address preserving investigation records and collected data. This playbook is my application of those ideas to an analyst's responsibilities; the framework does not grant response authority.

## Limitations

- Available records determine what I can conclude. A logging gap or no-match search does not prove an event never happened, especially if logs were tampered.
- An antivirus action, a reputation match, or an aggregate list of messages does not establish the complete execution timeline.
- Encrypted packet metadata can support a connection observation without identifying its content or originating executable.
- Memory acquisition and deeper forensic work require the proper tools, competence, authorization, and evidence-handling procedure.
- An approval to investigate one endpoint does not automatically extend to other accounts or systems.
- This educational playbook must be adapted to an organization's procedures, service needs, and assigned responsibilities before operational use.

## Reflection

Earlier in the course, I would have focused on the malware name, the antivirus result, and whether the file was deleted. I now see how much could be missed in between. I would want to know whether a process started, what it did while it was running, and whether the security action happened before or afterward.

The biggest change is the depth of my triage, especially preserving volatile evidence before it disappears and using my supervisor's scope to guide the next step. I also learned to correct my interpretation of the tools. A Splunk list of distinct messages is not a count of infections, and a packet's protocol does not prove what application created every connection. I need to explain both what the evidence shows and what I still cannot determine.

## AI use and verification

ChatGPT (OpenAI) helped organize this playbook and revise the wording, including the original invented example. It did not collect endpoint evidence, run searches or captures, approve response actions, or publish this page.

The escalation method reuses the AI handoff record already retained in my private casebook. That record identifies ChatGPT, December 8, 2026, with the model unspecified; source checks were revisited with AI assistance on December 9. It uses a permitted fictional teaching packet and does not establish completion of a separate weekly simulation. The transcript, source screenshots, and course-specific record remain private in Blackboard.

| Check retained from that record | Result and correction |
| --- | --- |
| Compare an execution claim with the recorded security action and endpoint evidence. | A download block alone did not establish execution. The source provided no endpoint finding to settle that question. |
| Compare response and ownership claims with the supplied action/status record. | Isolation and an accepted transfer were not recorded. A proposed check or receiving role could not be described as an action already completed. |

The teaching material included an illustrative draft with unsupported execution and isolation claims. Those claims were rejected; they are not presented as errors found in the actual retained AI response. I also requested more natural wording that accurately describes what I would do.

**Analyst judgment for final review:** I cannot conclude that malware ran or that a computer was isolated from the evidence in that teaching example. I would ask my supervisor to approve the next endpoint check and confirm who should receive the case. I would keep the missing evidence visible and would not report proposed actions as completed. Final approval of this wording is pending my review.

## Related artifacts

- [System Security — Data-to-Decision Playbook](../System-Security/data-to-decision-playbook.md): companion review draft built from my supplied antivirus walkthrough and corrected interpretation.
- [Connection Security — Protocol Evidence](../Connection-Security/protocol-evidence.md): companion review draft built from my supplied Wireshark work and packet-field checks.

These are linked working drafts. Public URLs and signed-out access will be checked after the files are uploaded to my personal repository.

## Sources

1. NIST. *SP 800-61 Rev. 3: Incident Response Recommendations and Considerations for Cybersecurity Risk Management* (April 2025). Sections 2.1 and RS.AN-06/07. Linked above; reviewed December 9, 2026.
2. NIST. *SP 800-86: Guide to Integrating Forensic Techniques into Incident Response* (August 2006). Sections 3.1 and 5.2.1. Older forensic reference used for collection principles; current response framing comes from Rev. 3 above.
3. MITRE ATT&CK. *WarzoneRAT, S0670*. Linked above; used to select behavior-based checks, not to establish a local infection.
4. Cisco Networking Academy coursework and my own activity records, Autumn 2026. Private source records support the learning reflection and companion drafts; vendor answer sheets and assessment screenshots are excluded.

