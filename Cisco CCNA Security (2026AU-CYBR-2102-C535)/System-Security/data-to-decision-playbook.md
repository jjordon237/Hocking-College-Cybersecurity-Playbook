
# Data-to-Decision Playbook

**Author:** James Jordon  
**Course:** Cisco CCNA Security, CYBR 2102-C535, Autumn 2026  
**Knowledge area:** System Security  
**Skills:** source selection, Splunk-query interpretation, evidence correlation, and supported analysis  
**Crosscutting concepts:** Risk, Adversarial Thinking, Systems Thinking, and Responsible AI  
**Status:** Companion review draft. The separate Artifact 1 rubric and final publication still need review.

## Purpose and scope

This method explains how I would turn a security-tool result into a conclusion that another analyst can check. It is based on my supplied NetAcad antivirus walkthrough and the correction I made to my interpretation. The walkthrough used vendor-provided Splunk views; I did not run those searches myself.

My separate Warzone RAT research asked whether a suspicious file ran or was blocked. I would need matching endpoint evidence to answer that question. I do not treat the antivirus walkthrough as evidence that the researched file was on the same system.

## Method

| Step | What I would do | What I would record |
| --- | --- | --- |
| 1. Name the question | Decide whether I am assessing file reputation, a security action, execution, or response outcome. | Case identity, assigned host/window, and the exact question. |
| 2. Identify the source | Distinguish the event's originating host, input/source, source type, and application field. | Source activity, field definitions, time scope, and source locator. |
| 3. Read the query | Check whether it lists, groups, counts, or orders results. | Relevant query and its supported meaning. |
| 4. Separate observations from claims | Describe what is displayed before deciding what happened. | Evidence ID, observation, interpretation, and limitation. |
| 5. Correlate the underlying records | Request permitted file/process/security-action events for the same host and time window. | Full file identity, process/parent identifiers, timestamps, actions, and outcomes. |
| 6. Decide and explain the limit | Retain alternatives and identify the next check. | Supported conclusion, confidence, missing evidence, and receiving role if escalation is needed. |

## Correction from my course work

My original written explanation treated the host summary as showing how many times antivirus events occurred. The supplied query used `stats values(Message) by host`. [Splunk's values() documentation](https://help.splunk.com/en/splunk-enterprise/spl-search-reference/9.4/statistical-and-charting-functions/multivalue-stats-and-chart-functions) explains that this returns distinct field values. It does not count infections or preserve the original event sequence.

The corrected observation is that the summary lists different antivirus messages associated with each host. A reported deletion warrants checking the underlying event and process timeline. It does not settle whether the file ran first or whether the system was fully remediated.

## Evidence and limitations

The private source is my Week 4 Activity 4.3 record and its embedded Summary image, indexed as S-01/S-02 in the SOC casebook. My Professional Practice 3 record explains the before/after correction. Those source records remain private in Blackboard.

There is no event-level export here tying the Week 3 hash to an assigned endpoint. I cannot turn the grouped vendor view into an execution finding, a prevention finding, or an infection count. A missing event also needs to be considered alongside the log's coverage and retention.

## Reflection and AI verification

This correction changed how I read a tool result. Before deciding that something was counted, I need to check what the query actually does. I also need the underlying records before turning a security message into an incident conclusion.

ChatGPT helped organize the explanation and compare the supplied query with Splunk's documentation. One check concerned the function shown in the screenshot; the second concerned its documented meaning. The correction is to describe distinct messages rather than event frequency. No new query was executed. Historical AI-record limitations remain identified in the private casebook; this draft does not claim that missing transcripts were recovered.

## Related work

- [Organizational Security — Incident Triage and Escalation Playbook](../Organizational-Security/incident-triage-escalation-playbook.md)
- [Connection Security — Protocol Evidence](../Connection-Security/protocol-evidence.md)

