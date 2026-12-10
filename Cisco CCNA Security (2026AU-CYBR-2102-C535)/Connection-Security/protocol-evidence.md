# Protocol Evidence: A Wireshark Observation and Its Limits

**Author:** James Jordon  
**Course:** Cisco CCNA Security, CYBR 2102-C535, Autumn 2026  
**Knowledge area:** Connection Security  
**Skills:** packet analysis, display-filter testing, protocol interpretation, and reproducible evidence handling  
**Crosscutting concepts:** Confidentiality, Systems Thinking, Risk, and Responsible AI  
**Status:** Companion review draft. The separate Artifact 2 rubric and final publication still need review.

## Purpose and scope

This draft describes what I learned from my personally performed Wireshark exercise and a separate browsing capture in the approved Cisco lab VM. My report identifies November 15, 2026, and interface `enp0s3` for the exploratory capture. It is separate from my malware research and the vendor antivirus walkthrough.

The goal is to make a packet-level observation another analyst can locate, then explain what additional evidence would be needed for a broader claim. No credentials, raw captures, vendor answers, or account screenshots are included here.

## Method and recorded observations

| Step | Recorded work or reusable check | Result / limitation |
| --- | --- | --- |
| 1. Record context | Identify the VM, interface, capture filename/window, and question before interpreting traffic. | The report names the VM/interface/date; the raw filename and exact capture window were not retained in the casebook index. |
| 2. Test the proposed filter | My written lab records testing the Telnet/SSH filter shown below. | Syntax was accepted and zero matches were reported. The final QUIC screenshot does not independently show that earlier no-match result. |
| 3. Follow the observed protocol | The later exploratory view used `quic`. | The retained final image displays 22,372 of 25,292 packets, approximately 88.5%. This is a packet proportion, not bandwidth. |
| 4. Verify a record | Inspect the protocol and UDP fields of selected frame 177. | The recorded packet has QUIC IETF identification, UDP source port 443, and destination port 58752. |
| 5. Limit the conclusion | Compare the question with what the fields actually establish. | The capture supports substantial QUIC/UDP traffic. It does not attribute every packet to the videos I was watching or identify the remote system's role. |

The initial filter recorded in the lab was:

```text
tcp.port == 23 || tcp.port == 22
```

The protocol field name `quic` is identified in the [official Wireshark QUIC reference](https://www.wireshark.org/docs/dfref/q/quic.html). The packet counts and selected-frame fields come from my retained lab record, indexed as W-01/W-02 in the private SOC casebook.

## Correction and next check

My original report described the remote address as a likely gateway for the service I was viewing. That went beyond the visible packet fields. The corrected statement identifies the protocol and endpoints without assigning a gateway role or attributing every connection to one application.

To investigate further, I would preserve the original capture, record its start/end times and time zone, and correlate permitted DNS and endpoint process records. Encrypted content and server/application attribution would remain limited by the evidence available.

## Reflection and AI verification

A valid filter can still be the wrong filter for the question. The Telnet/SSH filter had a legitimate purpose, but it did not answer the separate browsing question. Reviewing the actual packets helped me correct that mismatch.

ChatGPT assisted with the original filter discussion, comparison wording, and later review. Two retained checks compare the final image's packet counts and frame 177's protocol/UDP fields with the written explanation. The correction removes unsupported application/gateway attribution. No new capture was made for this draft. The complete original AI response remains unavailable; the private casebook records that gap rather than reconstructing a transcript.

## Related work

- [Organizational Security — Incident Triage and Escalation Playbook](../Organizational-Security/incident-triage-escalation-playbook.md)
- [System Security — Data-to-Decision Playbook](../System-Security/data-to-decision-playbook.md)

