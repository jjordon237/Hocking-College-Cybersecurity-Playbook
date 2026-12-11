# Five-minute analyst briefing

[Companion casebook](./Jordon_CYBR2102_FinalCasebook.md)

**James T. Jordon - CYBR-2102 Cyber Operations - December 10, 2026**

Case: S — What the antivirus summary can actually tell me.

| Time | Explain | Show in the casebook |
| --- | --- | --- |
| 0:00-0:30 | Question, fictional scope and supplied-view interpretation. | Executive summary; S analysis. |
| 0:30-2:00 | S-01/S-02, saved query, documentation check and missing event context. | Evidence index; S analysis. |
| 2:00-3:30 | Supported conclusion, before/after correction, alternative and uncertainty. | S analysis; AI checks. |
| 3:30-4:30 | Specific evidence request, receiving lead, scope and action status. | Proposed S-case handoff. |
| 4:30-5:00 | Main limitation, verified AI suggestion and correction. | AI checks; reflection. |

### Points to keep in mind

- I reviewed the supplied view; I did not run a live investigation.

- The query lists different messages, not how often each one happened.

- A file being deleted does not tell me whether it ran first.

- I need to connect the same file, computer, process and time.

- I would ask the lead to confirm the next check and the authority to do it.

### Before presenting

Have the S-case analysis, evidence index and AI checks open beside the script. After the presentation, write down the real reviewer question, your answer or follow-up, and the improvement you made.

## Speaking script: scope and evidence

### 0:00-0:30 - Question and scope

My case comes from NetAcad's Infected walkthrough for the fictional Frothly company. I wanted to understand what its antivirus summary could tell me about a suspicious file. Did the file run, or did antivirus stop it first? I reviewed the supplied Splunk view rather than running the search myself. This is separate from my hash research and the Wireshark work I did in the training VM.

### 0:30-2:00 - Evidence and method

The starting point is my original Activity 4.3 document. I labeled the saved query and Summary image S-01, and my written interpretation S-02. Those labels help a reviewer find exactly what I checked. They refer to the same source, so I do not treat them as independent evidence.

The query selects Symantec AntiVirus application events and groups messages by host. The part I needed to understand was values of Message, grouped by host. I originally read that as showing how often messages occurred. Checking Splunk's documentation showed that it returns distinct messages. The same message could appear many times in the underlying logs and still appear just once in this list.

That matters because the view includes messages about deletion, failed cleaning and failed quarantine. They give me reasons to look further, but the summary does not show the sequence of events. Its time selector also says All time. Before investigating one computer, I would need an assigned time window rather than treating that broad display as my scope.

## Speaking script: assessment and recommendation

### 2:00-3:30 - Interpretation and alternative

What I can say is that the supplied view contains those different antivirus messages for the listed hosts. What I cannot say from it is how many infections occurred or whether a computer was fully cleaned. My original count explanation needed correction. I needed to read what the query actually measured before using the result to describe what happened.

There are two possibilities I would want to separate. Antivirus may have deleted a downloaded file before it ran. It may also have found and deleted the file after it had already executed. A successful deletion message could appear in either situation. Without the underlying timeline, I cannot tell which happened here.

I also cannot attach the separate Warzone hash to this walkthrough just because both activities involve malware. The records would need to connect that exact file to the same computer and time period. That connection is missing.

I am confident in the query correction because I can show the operation and the reference that explains it. The execution question remains open. Saying that clearly is more useful than guessing that the computer was either safe or infected.

### 3:30-4:30 - Recommendation, owner and next check

My recommendation is to ask the instructor-designated SOC lead for the next useful records. First I would confirm the computer, time window and time zone. Then I would compare the full antivirus events with the file hash, process and parent-process records, and the action timestamps. I would also check that the logs cover the period and that their clocks can be compared.

The lead would confirm scope and who should handle those checks. Collection or changes beyond my assignment would need the proper approval. My handoff is still a proposed training note: it does not record an accepted transfer, isolation or cleanup. If later records showed continuing malicious activity, I would bring that to the lead promptly and reassess the urgency.

### 4:30-5:00 - Limitation and AI lesson

One AI suggestion I verified was to read the output as distinct messages. I checked that against the screenshot and Splunk's reference, then corrected my count interpretation. The main lesson is to understand what a result measures before deciding what it means. I can explain the correction, the evidence behind it and the next check, even though I cannot yet answer whether the file ran.

## Questions to practice before presenting

These are practice questions and possible answers. Use them to rehearse; the completed briefing record should contain the question your reviewer actually asks.

### Why does a successful deletion not prove prevention?

A successful deletion message reports that a file was removed, but it does not tell me what happened earlier. I would compare the matching file, process and action times to decide whether it ran first.

### What exactly did you operate yourself?

I performed the separate Wireshark work in the course VM. In this antivirus case, I reviewed the supplied Splunk view. The final revision uses those existing records; I did not run a new query or collect endpoint evidence.

### What would change your decision?

Records linking the same file, computer and time period to a process and the antivirus action could change the assessment. I would also need to understand the timing and logging coverage before claiming execution or prevention.

### How did you verify AI rather than just disclose it?

I checked the saved query against Splunk's explanation of values(), then corrected my wording. Professional Practice 3 records that change. The private AI audit shows which parts of the original exchanges were saved and which are missing.

### Are these cases one incident?

They are separate activities. H is the hash research, S is the supplied antivirus walkthrough and W is my own VM capture. I have no evidence that they describe one shared incident.

### Why did you leave the result inconclusive?

The summary does not answer the execution question. Leaving it open lets me name the missing records and ask for a specific next check instead of hiding that uncertainty in a confident claim.

### After the reviewer discussion

Write down the real question and your response. If you could not answer, record what you would check next. Then make one improvement based on the discussion and note where you changed the document.

## Briefing record — complete after presenting

Use this page for the actual presentation and reviewer discussion. The briefing was still to be completed in the December 10 update. Enter the real date, format, question, response and improvement after the event, using the course-approved format.

| Field | Actual record |
| --- | --- |
| Delivery status | Not yet delivered in the student update of December 10, 2026. |
| Actual delivery date, time and time zone |  |
| Format / duration / group or approval reference |  |
| Reviewer name or approved identifier |  |
| Reviewer's actual substantive question |  |
| Your response or planned follow-up |  |
| One improvement actually made; location and date |  |

The practice questions are for rehearsal; record the real exchange here.
