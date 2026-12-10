# Research for stop-digging

The reasoning behind the rules of `skills/stop-digging`, and where its ideas come from. No skill names this file, so agents do not load it.

## Reasoning

### Escalation of commitment

People keep investing in a failing course of action, more so when they chose it themselves and when it looks close to done. This is one of the better-replicated findings in decision research.

- The law of holes, which this skill is named after: when you are in a hole, stop digging.

### Sunk costs

Only future costs and benefits should decide the next step. The evidence that people actually fall for sunk costs is mixed, but agents show the same pattern for another reason: their own failed attempts sit in their context and shape the next one.

- Opportunity cost: the time spent digging is time not spent on a better idea, or on asking.

### Fixation

A method that worked before hides a simpler one. A plain warning to look again was enough to free many subjects in the original study.

- The Einstellung effect.

### Agents in the same hole

Repeating failed steps is among the most common causes of failed agent runs. In one analysis of SWE-agent runs, an edit succeeded 90% of the time at first but only 57% after a failed edit, and failed runs took about three and a half times as many steps. In a 2025 study of multi-agent systems, step repetition was the most frequent failure mode.

### Deciding when to quit in advance

A stop condition set before the work starts is easier to honor than one decided in the middle of it. These are called kill criteria.

## Sources

- Escalation of commitment: Staw (1976), and the meta-analysis by Sleesman and others (2012).
- The Einstellung effect: Luchins (1942).
- "Why Do Multi-Agent LLM Systems Fail?" (2025): https://arxiv.org/abs/2503.13657
- A study of failed issue-solving runs (2025): https://arxiv.org/abs/2509.13941
- Annie Duke, *Quit* (2022), on kill criteria.
