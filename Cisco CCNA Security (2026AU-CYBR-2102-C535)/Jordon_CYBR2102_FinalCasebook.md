# Final SOC Analyst Casebook

> **Public portfolio version.** The full training indicator and lab addresses are withheld. Original course files, full vendor answers and actual AI transcripts remain in the private course submission.

[Five-minute briefing](./Jordon_CYBR2102_Five_Minute_Briefing.md)

**Student:** James T. Jordon

**Course:** Cisco CCNA Security (2026AU-CYBR-2102-C535), CYBR-2102 Cyber Operations

**Semester:** Autumn 2026

**Date:** Final production revision, December 10, 2026, America/New_York

**GitHub Repository:** [Hocking College Cybersecurity Playbook](https://github.com/jjordon237/Hocking-College-Cybersecurity-Playbook)

### About this casebook

This casebook brings together my hash research, my review of supplied Splunk views, and packet captures I performed in the course VM. These are classroom activities. I explain what I found, where my first interpretation needed correction, and what I would need to check before reaching a stronger conclusion.

### What I learned

A security message can be accurate and still leave an important question unanswered. A file being deleted, for example, does not tell me whether it ran first. That distinction changed how I approached the antivirus example and how I explained the limits of my other work.

### How the files are organized

This Markdown copy is the public portfolio version of my casebook. The complete course submission and original evidence remain private in Blackboard. The briefing record and public-link checks still need to be completed after those steps occur and feedback is given.

## 1. Executive summary and contents

My clearest correction involved the antivirus summary. I first described it as showing how often events occurred. Checking the query showed that it listed different messages for each computer instead. That changed the question I needed to answer: did the file run before the antivirus removed it? I applied the same care to my hash research and Wireshark analysis, where the records also showed useful facts without answering every question. [H-01/H-02; S-01/S-02; W-01/W-02]

| Case | Existing source and work performed | What I can conclude |
| --- | --- | --- |
| H - indicator | Week 3 written research and CyberChef image. | Research lead only. Exact report and local execution/prevention remain unverified. |
| S - antivirus | Interpreted the supplied NetAcad 4.3 Splunk view; no search execution claimed. | Grouped message evidence supports a request for full events, not an infection count or verified cleanup. |
| W - protocol | Personally performed Wireshark work in the training VM; final review uses the saved report/image. | QUIC/UDP observations are supported. Content, originating executable and complete application attribution are not. |

I keep these activities separate because the records do not connect them to the same computer, person or time period. The cloud and identity walkthroughs provide background for Artifact 1. The fictional AI handoff is a separate teaching example.

### Contents

- [1. Executive summary and contents](#1-executive-summary-and-contents)

- [2. Evidence index: hash research and antivirus](#2-evidence-index-hash-research-and-antivirus)

- [3. Evidence index: packet analysis and supporting records](#3-evidence-index-packet-analysis-and-supporting-records)

- [4. Case H: what the hash can tell me](#4-case-h-what-the-hash-can-tell-me)

- [5. Case S: reading the antivirus summary correctly](#5-case-s-reading-the-antivirus-summary-correctly)

- [6. Case W: what I found in the packet capture](#6-case-w-what-i-found-in-the-packet-capture)

- [7. Keeping the evidence organized](#7-keeping-the-evidence-organized)

- [8. How I would handle an incident](#8-how-i-would-handle-an-incident)

- [9. Handoff for the antivirus case](#9-handoff-for-the-antivirus-case)

- [10. Portfolio artifacts and links](#10-portfolio-artifacts-and-links)

- [11. How I used the feedback](#11-how-i-used-the-feedback)

- [12. Reviewing the required AI records](#12-reviewing-the-required-ai-records)

- [13. AI checks and my decisions](#13-ai-checks-and-my-decisions)

- [14. Reflection and AI-use verification](#14-reflection-and-ai-use-verification)

- [15. Briefing record](#15-briefing-record)

- [16. Final submission checks](#16-final-submission-checks)

- [17. References and source files](#17-references-and-source-files)

## 2. Evidence index: hash research and antivirus

The table below shows where to find each item in the private evidence ZIP. I kept the original files unchanged and extracted three images to make the checks easier to follow. December 10, 2026 is the final review date; it is not a substitute for an unknown collection or event date. Evidence_Index.csv gives the same details in a spreadsheet-friendly format.

| ID | Private source and location | What I found and when | Limits and public version |
| --- | --- | --- | --- |
| H-01 | evidence/originals/Jordon_W3_ThreatIntelligence.docx; first student-written research paragraph. | Original lookup/report date unrecorded. Notes associate the full indicator with Warzone RAT. | Exact report unverified; no local record. General method only is public. |
| H-02 | Same DOCX, embedded image 4. Also evidence/extracted/H-02_CyberChef_embedded-image4.png. | Original run/capture date/time zone unrecorded. Three inputs together; output length 160, Unknown. | No individual algorithm validation. Public wording describes the method correction. |
| S-01 | evidence/originals/Jordon_W4_Activity43.docx; embedded image 1, Summary query/time selector. | Vendor-supplied view; original capture date/time zone unrecorded. All time selected; `values(Message)` grouped by host. | Not personally executed or a target timeline. Artifact 1 publishes original explanation only. |
| S-02 | Same DOCX; paragraph beginning The host summary counts show and embedded image 1. | Original observation date unrecorded. Original frequency explanation corrected using the query/reference. | Not infection counts or proof of prevention. Artifact 1 publishes the corrected interpretation. |

S-01 and S-02 refer to different checks of the same source, not two separate screenshots. The extracted image is evidence/extracted/S-01_S-02_VendorSummary_embedded-image1.png.

The full training indicator stays in the private H-01 record. Nothing in the antivirus view connects that indicator to its messages. Original screenshots and complete course answers stay private; this public version explains my method and conclusions.

## 3. Evidence index: packet analysis and supporting records

| ID | Private source and location | What I found and when | Limits and public version |
| --- | --- | --- | --- |
| W-01 | evidence/originals/Jordon_W5_Wireshark.docx; Verification Results and embedded image 9. | Written lab date November 15, 2026; training VM, `enp0s3`. Text reports initial zero matches; final image shows 22,372 / 25,292 QUIC packets. | Raw capture and exact window/time zone absent. Artifact 2 uses sanitized fields and derivatives. |
| W-02 | Same DOCX; Packet-Field Verification and image 9, selected frame 177. | Same separate capture context. QUIC IETF; UDP source port 443, destination 58752. | No process identity, gateway role or application-wide attribution. Public addresses are omitted. |

W-01 and W-02 both point to evidence/extracted/W-01_W-02_QUIC_embedded-image9.png. That image shows the final QUIC view. The earlier zero-match result is recorded in my written lab report. The Telnet and SSH examples in Artifact 2 came from separate localhost captures.

| Supporting ID | Private source | Why it is included |
| --- | --- | --- |
| A1-CLOUD / A1-IDENTITY | evidence/originals/Jordon_W4_Activity41.docx and Jordon_W4_Activity42.docx; student notes after directions. | Separate background for Artifact 1. No shared incident or successful misuse is inferred. |
| F-01 | evidence/originals/Professional Practice 2_SOC_Analysis_James_Jordon.docx; feedback headed Scope, Evidence, Workflow, Documentation/Privacy and Success checks. | Instructor feedback, not event evidence. |
| F-02 / F-03 | evidence/originals/Jordon_ProfessionalPractice3.docx, Sections 2-5; Jordon_ProfessionalPractice2.docx, Example 1 and before/after wording. | Retained analyst corrections: distinct values and unsupported gateway inference. The Week 6 activity label is separate from the November 15 capture date. |
| AI-01 to AI-04 | ai_records/AI_Records_Audit.md and the individually named retained records; original milestone files in evidence/originals/. | Actual retained text, source checks, decisions and historical gaps. AI is not event evidence. |

Source_Register.csv helps locate the other milestones, feedback, guides and drafts. SHA256_Manifest.csv records file sizes and hashes from final assembly, so changes to those packaged files can be detected. It does not establish a collection history that was never recorded.

## 4. Case H: what the hash can tell me

I wanted to know whether the file in my Week 3 research had actually run on a Frothly computer, or whether it had been stopped beforehand. The records available to me begin with a hash and a written malware association, rather than evidence from an assigned computer. [H-01/H-02]

### Indicator from my Week 3 notes

*Training indicator H-01; the full hash is kept in the private evidence.*

Its 64 hexadecimal characters fit the usual SHA-256 format. That is a useful starting point, but the saved CyberChef result does not confirm this input on its own or verify which report belongs to it.

My notes associate the hash with Warzone RAT. When I compare that statement with image 4, I can see that three hashes were entered into CyberChef together. The output says length 160 and Unknown. That combined result cannot verify the target separately. I also lack a matching sample report, an assigned computer and time window, and the process and antivirus records needed to establish what happened locally. Screenshots for other samples cannot fill those gaps. [H-01/H-02]

This gives me a lead to investigate, not proof of an infection. MITRE confirms that Warzone and Ave Maria are associated names, but that does not verify this exact sample or show that it was on a Frothly computer. [R1]

| Plausible explanation | Evidence needed to distinguish it |
| --- | --- |
| The indicator was only a research example. | An authorized endpoint record containing the same full file identity. |
| A file was present but prevented from executing. | Matching security action and timing, with adequate endpoint coverage. |
| The file ran before a response action. | Matching host/file/process/parent records and a defensible event/action sequence. |

Several explanations still fit the information, as the table shows. The file may have been only a research example, or it may have been present and either blocked or executed. I cannot choose between those explanations from these records, and missing records are not a reason to call the computer clean.

My next step would be to ask the instructor-designated SOC lead for the assigned computer, time window and time zone, the exact sample report, and any matching process and security events. Until those records are available, I would leave execution and prevention unresolved. This final review uses the existing course work; it does not add a new lookup, collection or response action.

## 5. Case S: reading the antivirus summary correctly

This case asks what the antivirus summary in NetAcad Activity 4.3 can actually tell me. I reviewed the supplied Splunk view for the fictional Frothly environment; I did not run its search. The question is whether its messages show what happened to a file, including whether it ran before a security action. [S-01/S-02]

I compared the saved query with my original explanation and Splunk's documentation. The query selects Symantec AntiVirus application events and uses the operation below. The time selector says All time, so it does not give me a justified investigation window for one computer.

```spl
stats values(Message) by host
```

| Visible field/operation | Supported meaning |
| --- | --- |
| sourcetype = wineventlog | Source-type classification in this supplied selection. |
| source = WinEventLog:Application | The selected event input/source. |
| SourceName = Symantec AntiVirus | Provider/application context; different from source and sourcetype. |
| `values(Message)` by host | Distinct Message values grouped by host; not repeated-event counts or chronological order. |

My original explanation treated the result as a count of event occurrences. The query does something different: it lists distinct Message values for each host. Repeated messages can collapse into one entry. The view includes deletion and failed cleaning or quarantine messages, but it does not put those actions into an execution timeline. [S-01/S-02; R2/R3]

There are at least two reasonable explanations. Antivirus might have removed a downloaded file before it ran, or it might have found and removed the file after execution. A successful deletion message could fit either situation. I would need the underlying events to tell which one occurred.

I am confident about the query correction because I can point to both the saved operation and its documented meaning. I cannot make the same claim about execution or complete cleanup. The summary helps decide what to review next; it does not count confirmed infections or connect the messages to the separate H-case hash.

I would ask the training SOC lead for the relevant computer and time window, then compare the full antivirus events with file and process records. The useful details include the full file hash and path, process and parent process, timestamps, and the action and its result. I would also check whether the logs cover the period and whether their clocks agree. The handoff later in this casebook turns that request into a short note another analyst could use.

## 6. Case W: what I found in the packet capture

In my Week 5 work, I used Wireshark in the approved training VM to compare traffic and explore a separate browsing capture. The report dates the exercise November 15, 2026 and names interface `enp0s3`. Here I am reviewing that saved report and image, rather than making a new capture. The localhost Telnet and SSH sessions remain separate from the browsing capture. [W-01/W-02]

The first suggested filter was `tcp.port == 23 || tcp.port == 22`. My written report says Wireshark accepted it but found zero matches. That result did not answer the browsing question, so I used quic to examine the traffic actually present. The final image shows 22,372 displayed packets out of 25,292 captured packets. Wireshark's reference identifies quic as its QUIC IETF field. [W-01; R5]

| Displayed QUIC packets | Total captured packets | Share by packet count |
| --- | --- | --- |
| 22,372 | 25,292 | 88.5% |

These are packet counts from W-01. The other 2,920 packets did not match the QUIC filter.

| Selected record | Visible value in frame 177 |
| --- | --- |
| Source / destination | [external endpoint] to [lab VM] (private course evidence). |
| Transport and ports | UDP; source 443, destination 58752. |
| Protocol label | QUIC IETF. |

About 88.5% of the packets in that saved view matched quic. Frame 177 also shows QUIC IETF over UDP, with the ports listed below. Those observations are supported by the image. The percentage describes packets, not bandwidth, and the image does not show the earlier zero-match test. [W-01/W-02]

I originally went too far by describing the remote address as a likely gateway for the service I was viewing. The packet fields do not establish that role, and background connections could also contribute to the capture. I kept the correction recorded in Professional Practice 2: describe the endpoints and protocol, then ask for more evidence before attributing every connection to one application. [F-03]

I can stand behind the packet-level observation, but the raw capture file and its exact start/end time and time zone are missing from this package. The DOCX alone cannot reproduce the capture analysis. If those records became available, I would ask an authorized network or endpoint analyst to help compare them with DNS and process/session records. That would help test application attribution; the browsing capture does not establish a connection to either malware case.

## 7. Keeping the evidence organized

I kept the original documents unchanged and put my review in separate files. The extracted images make the important checks easier to find. The manifest's SHA-256 hashes were created when the package was assembled; they can reveal later changes, but they cannot tell me when an original screenshot was taken or recreate a missing chain of custody.

| Handling step | Recorded in this final package | Remaining limit |
| --- | --- | --- |
| Identify source | Case ID, original filename, section/image locator and context. | Some source collection dates and time zones were never recorded. |
| Preserve original | Original document bytes retained; extracted images are labeled derivatives of those documents. | No original packet capture or raw endpoint-event export was supplied. |
| Verify package integrity | SHA256_Manifest.csv lists relative path, size and digest. | These are final-assembly hashes, not hashes taken at the original event/collection. |
| Separate access | Full evidence and AI records in private Blackboard supporting ZIP. | This casebook itself is not the public portfolio artifact. |
| Publish minimum | Original method, sanitized fields, qualified conclusions and AI disclosure. | Review the actual public repository content/history and links before release. |

### What I would need before making a stronger claim

| Proposed conclusion | Minimum correlation or check required |
| --- | --- |
| Exact file executed | Matching full file identity on the assigned endpoint and window, with process/parent and event context sufficient for that finding. |
| Attempt was prevented | Matching block/action semantics and timing, assessed against endpoint visibility and possible earlier execution. |
| Response succeeded | Approved action record, observed result, follow-up checks and an authorized decision on remaining risk. |
| Application created traffic | Compatible host/time context plus permitted process/session, DNS or application corroboration. |

For an authorized live collection, I would record who collected the evidence, who approved it, the tool and method, the start/end times and time zone, and where the output was saved. I would also record integrity hashes, transfers and any effect on the system. Evidence that disappears quickly may need attention first, while the lead coordinates any urgent protective action. No live collection took place for this final review.

Where a record is missing, I leave the question open and explain the next useful check. That is more useful to the next analyst than filling the gap with an assumption.

## 8. How I would handle an incident

This is the workflow I would follow after receiving an assignment. I use the course's response stages alongside NIST SP 800-61 Rev. 3 and CSF 2.0: prepare, detect and analyze, respond, recover, and improve. The framework helps organize the work; the organization's incident plan and delegated authority determine what I am allowed to do. [R6]

| Stage and decision | Analyst work and preservation | Owner / approval / completion record |
| --- | --- | --- |
| Prepare and accept scope | Record case identity, original source, assigned systems/accounts, window/time zone, permitted tools and evidence location. | Lead confirms scope; record current owner. Do not assume a research lead assigns a live endpoint. |
| Validate and preserve | Compare claim with source; separate reputation, detection and execution. Preserve approved volatile and nonvolatile records without unnecessarily delaying urgent authorized protection. | Analyst reviews; authorized collector acquires. Record tool/method, timestamps, changes and integrity information. |
| Analyze and test alternatives | Match full file, stable host, process/parent, security-action and network context. Assess clock/coverage gaps. | Analyst documents evidence IDs, confidence, alternative and next check. Specialist or lead approves expanded access/scope. |
| Select disposition and hand off | Continue within scope, request evidence/expertise, or escalate credible active risk promptly. Name action status and requested decision. | Analyst recommends; lead prioritizes/authorizes under the plan. Record receiving role, actual acceptance and next update. |
| Contain and eradicate if approved | Execute only delegated/approved changes, coordinate service effects and retain action evidence. | Authorized administrator/response role records who did what and when, approval reference and outcome. None performed here. |
| Recover and verify | Verify the original exposure/control, endpoint/service condition, expected access and monitoring. Record residual risk and a reopening trigger. | System/service owner verifies operation; response lead accepts recovery/closure under policy. A scan result alone is insufficient. |
| Improve | Review evidence gaps, handoff quality and a concrete correction; update the method and retention habits. | Analyst and lead record lesson, owner, follow-up and verified completion where applicable. |

For these course cases, I would request the missing evidence first. If later records showed malicious execution, continuing suspicious access, possible ongoing data loss or a failed control creating active risk, I would notify the lead promptly. The response would depend on that evidence and the authority assigned under the incident plan.

## 9. Handoff for the antivirus case

This is the handoff I would use for the antivirus example. It has not been sent or accepted. It concerns the supplied Activity 4.3 records, not the separate hash research or VM capture.

| Field | Current record |
| --- | --- |
| Case / purpose | TRAIN-S - determine what the supplied antivirus host summary can establish. |
| Prepared by / record owner | James T. Jordon, student author. This identifies the report owner, not assignment of a production incident. |
| Preparation date / event context | December 10, 2026, America/New_York. Vendor-event time zone and assigned bounded window are not established. |
| Proposed recipient / decision owner | Instructor-designated training SOC lead; acceptance and assignment unrecorded. |
| Evidence and locators | S-01: Activity 4.3 embedded image 1, query/time selector. S-02: same image plus original host-summary paragraph. |
| Supported observations | Antivirus messages are grouped by host with `values(Message)`. Action/outcome text is present. The view supplies no reliable execution/action sequence. |
| Assessment and alternative | Evidence supports further event review. A file could be deleted before running or detected after execution; the summary cannot settle this. |
| Urgency | Routine training evidence request based on available records. Reassess promptly if authorized records establish credible continuing risk. |
| Requested next evidence | Assigned stable host/window/time zone; full matching antivirus events, file identity, process/parent and relevant detection/action timestamps; logging/clock context. |
| Approval needed | Lead confirms scope and authorizes any additional access, collection, containment or specialist referral. |
| Actions performed | Existing record comparison and report revision. No new query, endpoint collection, isolation, cleanup or account change. |
| Transfer / update | Not sent; no recipient acceptance. Lead would set owner, priority and update time after reviewing the request. |
| Private evidence | evidence/originals/Jordon_W4_Activity43.docx and the S-case extracted PNG in the supporting ZIP. |

### Handoff note

The antivirus summary lists different messages for each host, but it does not show whether a file ran before deletion. I recommend checking the full antivirus events against matching file and process records. Please confirm the computer, investigation window and permitted scope, and identify who should review those records. I have reviewed the existing course material; no isolation, cleanup or transfer of ownership is recorded.

## 10. Portfolio artifacts and links

I prepared the three artifacts in their required knowledge areas and used my latest Artifact 1 and 2 drafts for the revision. The links below show where the final files are intended to go. I still need to publish them and check each page while signed out. Access from this review environment was unavailable, so these links have not been confirmed as live.

| Artifact | Required knowledge area | Final content |
| --- | --- | --- |
| 1 | System Security | Data-to-Decision: Security Event Investigation and Log Analysis |
| 2 | Connection Security | Protocol Evidence and Diagnostic Playbook |
| 3 | Organizational Security | Incident Triage and Escalation Playbook |

**Artifact 1 — public page to publish and check**

[https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/system-security.html](https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/system-security.html)

[Repository file: System-Security/data-to-decision-playbook.md](https://github.com/jjordon237/Hocking-College-Cybersecurity-Playbook/blob/main/Cisco%20CCNA%20Security%20%282026AU-CYBR-2102-C535%29/System-Security/data-to-decision-playbook.md)

**Artifact 2 — public page to publish and check**

[https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/connection-security.html](https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/connection-security.html)

[Repository file: Connection-Security/protocol-evidence.md](https://github.com/jjordon237/Hocking-College-Cybersecurity-Playbook/blob/main/Cisco%20CCNA%20Security%20%282026AU-CYBR-2102-C535%29/Connection-Security/protocol-evidence.md)

**Artifact 3 — public page to publish and check**

[https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/organizational-security.html](https://jjordon237.github.io/CYBR-2600-Professional-Portfolio/cybr2102/organizational-security.html)

[Repository file: Organizational-Security/incident-triage-escalation-playbook.md](https://github.com/jjordon237/Hocking-College-Cybersecurity-Playbook/blob/main/Cisco%20CCNA%20Security%20%282026AU-CYBR-2102-C535%29/Organizational-Security/incident-triage-escalation-playbook.md)

The public ZIP has two upload folders: portfolio-site for my website repository and playbook-repository for my course playbook repository. Each website page links to its repository file. The private course casebook and evidence ZIP belong in Blackboard; this Markdown copy contains the sanitized analysis.

Link_Register.csv and Submission_Text.md list all six links. After publication, I need to check the actual pages while signed out and correct any path that differs from the prepared version.

## 11. How I used the feedback

The table below shows how the feedback changed my work. F-01 contains the original instructor comments. F-02 and F-03 record the later corrections to my antivirus and packet interpretations.

| Source / issue | Revision and reason | Location / evidence |
| --- | --- | --- |
| F-01: narrow the scope | Removed speculative phishing, training causes and lateral movement. Retained the exact H indicator and independent case identities. | Executive summary; H/S/W analyses. |
| F-01: strengthen correlation | Added stable endpoint, full file identity, process/parent and action-time requirements. Missing host/window remain explicit. | H/S next checks; decision table; handoff. |
| F-01: trace claims precisely | Added exact section/image locators and separated collection, lab, review and hypothetical dates. | Evidence index and CSV; source register. |
| F-02: correct the count claim | Changed event-frequency wording to distinct messages. Deletion still leaves execution timing unresolved. | S-02; S analysis; Artifact 1; AI check S2. |
| F-03: remove gateway assumption | Kept the observed endpoints/protocol; required corroboration for server role or application attribution. | W analysis; Artifact 2; Professional Practice 2. |
| M3: authority and handoff | Named scope, approval, action status, recipient acceptance and recovery checks without inventing completed actions. | Workflow; S handoff; Artifact 3. |
| Final audit: stale public draft | Corrected Artifact 1 count, compromise and quarantine wording; preserved separate cloud/identity contexts. | Final Artifact 1; original upload retained privately. |
| Final audit: production structure | Added contents, a separate W analysis, exact paths, manifest, reflection and briefing preparation. | Final casebook and private supporting package. |
| Final audit: AI history and links | Retained actual excerpts and historical gaps. Prepared public files and paths; publication remains unverified. | AI audit; link register; release checklist. |

The original milestones and before/after records remain in the private package, so a reviewer can follow each change back to its source. The final readability revision changes the explanation, not the evidence or findings.

## 12. Reviewing the required AI records

I reviewed the AI records already saved during the course. The private AI records folder contains the prompts, replies or excerpts that are actually available, along with their checks and corrections. Some documents preserve only part of an exchange. I label those gaps rather than presenting a later summary as a complete original chat.

| Record / case or artifact | What was saved | What is still missing |
| --- | --- | --- |
| AI-01 - November 29, 2026; H/S and Artifact 1 | ChatGPT; model unrecorded. M2 draft Sections 11-12 retain the initiating request and assistant responses. The same draft records H/S checks. | Retained course drafting exchange. Proposed decisions in the draft are distinguished from the analyst's later correction in F-02. |
| AI-02 - November 15 lab record; W / Artifact 2 | ChatGPT; model and exact chat time unrecorded. M2 retains a follow-up prompt; W source records the filter/result and two packet checks. | Full original prompt/reply remain unavailable. Zero result is written evidence, not visible in the final image. |
| AI-03 - November 30, 2026; H/S verification | M2 identifies ChatGPT, GPT-6.2; retains actual request/response excerpts, source checks and proposed brief. | Supplemental review, not the missing original Week 3 interaction. Model label is retained from that source, not independently inferred. |
| AI-04 - December 8, 2026; separate fictional C / Artifact 3 | M3 draft/reviewed record identify ChatGPT, model unrecorded; retain packet, prompt, response, checks and corrected handoff. | Separate teaching packet. The original guide is included as a retained text copy. No completion of removed weekly labs or live response is claimed. |
| Earlier Artifact 1 editorial synthesis | Uploaded public draft discloses AI organization of the three Week 4 records. | Exact earlier synthesis transcript is not retained. The selected S-case checks are available through AI-01/03 and F-02. |

There are also gaps in the supplied files: Section E of the Week 1 sheet is blank, and the separate fictional-SPL appendix is missing from Activity 4.2. The fictional C handoff does not replace either record. Separate Week 6 material is not used as incident evidence in these analyses.

I have disclosed the additional help with final editing and readability separately from the historical course work. Whether an incomplete older record is acceptable is a decision for my instructor. A new conversation cannot stand in for an exchange that is missing.

## 13. AI checks and my decisions

These are the checks behind my decisions. Each one points to a saved source or an official technical reference. The AI records explain what was suggested; the original evidence is what supports the case findings.

| Case / check | Source comparison and result | My decision or correction |
| --- | --- | --- |
| H1 | H-02 image 4: three inputs together; output length 160, Unknown. | Do not claim a successful individual algorithm check. |
| H2 | H-01 notes versus exact-report requirement; R1 verifies family aliases only. R4 explains why process/file context is useful. | Exact sample association and local execution/prevention stay unverified; request the missing report and endpoint records. |
| S1 | S-01 query versus field descriptions: source, sourcetype and provider are different selectors; `values(Message)` is visible. | Describe supplied-view interpretation and preserve the actual aggregation. |
| S2 | R2 values() reference versus S-02 original frequency prose. | Accept the verified distinct-values suggestion; correct the occurrence/infection-count interpretation. F-02 records the analyst's correction. |
| W1 | W-01 image 9/status bar versus written totals: 22,372 displayed / 25,292 total; R5 identifies quic. | Retain about 88.5% by packet count. Do not call it bandwidth or a visible rerun of the earlier zero result. |
| W2 | W-02 frame 177: QUIC IETF and UDP ports 443/58752. F-03 supplies before/after wording. | Retain the protocol observation; remove unsupported gateway/application attribution. |
| C1 - AI-04 | Week8_Resources_Retained_Text_Copy.md, Visual demonstration, text version, point 1 E1: blocked download. | No execution proof. The retained actual response correctly preserves that limit. |
| C2 - AI-04 | Same guide, point 1 E2/Case C and points 3-4: no endpoint finding, containment or accepted assignment supplied. | Keep proposed review distinct from completed isolation or accepted transfer. |

One suggestion I can explain in the briefing is the distinct-message correction. AI-01 recommended that interpretation. The saved query and Splunk reference support it, and Professional Practice 3 records the change to my explanation.

The correction was to stop calling the summary an event count. I also removed the unsupported gateway assumption from the packet analysis. In the separate Week 8 example, the execution/isolation sentence came from the teaching illustration, not the actual saved AI reply. Keeping that distinction avoids inventing an AI error that did not occur in the retained response.

## 14. Reflection and AI-use verification

The clearest mistake I corrected was reading the antivirus summary as a count of events. I had described how often messages occurred, but the query listed distinct messages instead. Checking the query changed my explanation and reminded me to ask a more useful question: what happened before the file was deleted? A deletion message alone cannot answer that.

I also became more careful about connecting a conclusion to the exact record behind it. My hash research, the supplied antivirus walkthrough and my own Wireshark capture each taught me something different. Combining them into one incident would hide those differences. In the packet work, I could identify QUIC over UDP, but I still needed more evidence before naming the remote system's role or attributing every connection to one application.

The habit I want to improve next is preserving the whole record at the time I do the work. That means saving captures with their filenames, time windows and time zones, and saving the actual AI exchange when an assignment requires it. A later summary is harder to check.

AI-use verification statement: I used ChatGPT to help organize, compare and edit my work, including this readability revision. The private package contains the actual AI text that was retained, its available tool/model details, checks, corrections and decisions. Some older exchanges are incomplete, and I have left those gaps visible. I am responsible for the conclusions and final wording, and I still need to complete the briefing and public-link checks.

Word count: 246, including the AI-use verification statement.

### Supporting AI records

The private AI records accompany this reflection so the checks can be reviewed directly. The reflection explains what I learned; it does not replace a required prompt, reply or verification record.

## 15. Briefing record

The briefing script, cue card and practice questions are ready. The presentation and reviewer discussion were not yet recorded in my December 10 update. I will complete the record below with the actual details after presenting.

The course calls for a five-minute briefing followed by about two minutes of reviewer discussion. If I need a recorded or other alternative format, that arrangement needs my instructor's approval.

| Field | Actual record |
| --- | --- |
| Delivery status | Not yet delivered in the student update of December 10, 2026. |
| Actual delivery date, time and time zone |  |
| Format / duration / group or approval reference |  |
| Reviewer name or approved identifier |  |
| Reviewer's actual substantive question |  |
| Your response or planned follow-up |  |
| One improvement actually made; location and date |  |

Use the reviewer's actual question and feedback here; the practice questions are for rehearsal.

## 16. Final submission checks

| Check | Package status / remaining action |
| --- | --- |
| Final casebook name | Jordon_CYBR2102_FinalCasebook.pdf prepared. The casebook, source references and form structure are checked during final assembly. |
| Evidence attachments | Indexed originals, extracted images, AI records, guides and manifest included in Jordon_CYBR2102_Private_Supporting_Evidence.zip. File paths must remain intact after extraction. |
| Artifact placement | Public files prepared under System Security, Connection Security and Organizational Security. Verify these are the versions actually published. |
| Publication / signed-out test | Pending. Upload the two public folder sets to their corresponding personal repositories, then open all three public pages and repository file links signed out. Record the real result in Link_Register.csv. |
| AI record integrity | Retained excerpts and checks are included; historical gaps remain explicit. Recover an existing original if available. Do not generate or backdate missing course history. |
| Final analyst review | Review the source-linked conclusions, reflection and public wording. Correct anything that does not match the actual work. No signature or final personal attestation is fabricated. |
| Briefing / reviewer record | Pending actual delivery, substantive reviewer question, response/follow-up and improvement. Fill the casebook record or attach the completed record from the briefing PDF. |
| Submission text | Submission_Text.md lists the final PDF, private ZIP and all six target links. Do not describe prepared URLs as tested or live. |
| Blackboard upload / receipt | Student action pending. Upload the correct files, reopen the submitted PDF/attachments and retain the actual submission receipt. No receipt is created by this package. |

The supplied directions set the deadline at December 10, 2026, 11:59 p.m. Eastern, with group briefings that afternoon. If I present outside the scheduled group, I need to record the format and date of the instructor-approved arrangement.

For publication, I will use the public-artifact files. The original course evidence, full answers, account details, score views and AI records stay in the private Blackboard submission.

Before calling the submission complete, I need the actual briefing record, working public links and Blackboard receipt. Preparing the documents is only one part of that process.

## 17. References and source files

These references helped me check terminology and methods. The course records provide the case evidence. The official sources were checked during the December 10 production review.

**R1 - MITRE ATT&CK, WarzoneRAT, S0670.** Associated software names and investigation leads only; does not validate H's exact sample. [Open reference](https://attack.mitre.org/software/S0670/)

**R2 - Splunk Enterprise 9.4, Multivalue stats and chart functions, values() description.** Distinct-value semantics and lexicographical ordering; supports the S-case correction. [Open reference](https://help.splunk.com/en/splunk-enterprise/spl-search-reference/9.4/statistical-and-charting-functions/multivalue-stats-and-chart-functions)

**R3 - Splunk Enterprise, Use default fields.** Host, source and sourcetype terminology. Case field values themselves come from S-01. [Open reference](https://help.splunk.com/en/splunk-enterprise/manage-knowledge-objects/knowledge-management-manual/9.2/fields-and-field-extractions/use-default-fields)

**R4 - Microsoft Sysinternals, Sysmon, Event ID 1.** Process-creation and identity context supports the proposed correlation method. No installation/configuration or actual case event is inferred. [Open reference](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon)

**R5 - Wireshark, Display Filter Reference: QUIC IETF.** Protocol field quic. Counts and selected-packet fields come from W-01/W-02. [Open reference](https://www.wireshark.org/docs/dfref/q/quic.html)

**R6 - NIST SP 800-61 Rev. 3, April 2025.** Current incident-response/CSF 2.0 framing, Section 2.1 and investigation-record outcomes RS.AN-06/07. Supersedes Rev. 2. [Open reference](https://csrc.nist.gov/pubs/sp/800/61/r3/final)

R8 — Week 8 Resources. The saved text is course_guides/Week8_Resources_Retained_Text_Copy.md. Its Visual demonstration, text version, points 1–4 supplies the fictional C example. It is a teaching source, not proof that the removed weekly assignments were completed.

Final Production Guide. The supplied guide is saved as course_guides/Final_Production_Guide.md. It explains the final structure, briefing timing and submission checks. The assignment and overview provide the 250-point rubric and deadline.

Feedback and earlier drafts. F-01/F-02/F-03 and the milestone documents are in evidence/originals/, along with the uploaded Artifact 1 and 2 drafts. The earlier Artifact 3 text is under revision/. Source_Register.csv gives the filenames and their purpose.

File packages. Jordon_CYBR2102_Private_Supporting_Evidence.zip is the private evidence package. Jordon_CYBR2102_Public_Artifacts.zip contains the prepared public files. This wording revision is part of final editing; it adds no new lab or historical AI record.
