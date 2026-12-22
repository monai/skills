### Plan

Reach a shared understanding with the user of the whole problem and how to solve it. Only research and propose. This overrides **Never Block on the Human**. The playbook ends at the shared understanding. What happens next, such as doing the work or writing a spec or tickets, is a separate request.

The **approach** is one coherent answer to the whole problem. A **proposal** is one part of the approach, written as your answer to a question you would otherwise ask. It is **open** until the user accepts it. Then it is a **decision**.

Questions asked one at a time get answers that are each best alone but contradict each other together. Resolving those contradictions takes more and smaller questions, which add more contradictions. Avoid this by working from the whole to the parts: form the approach first, then derive every proposal from it.

1. **Research.** Study the request, the material it touches, and how similar work is usually done. Delegate large or separate research questions. Look up or test facts yourself. Done when you can name every part of the problem and more research would not change the approach.
2. **Form the approach.** Answer the whole problem before you detail any part. Done when every part of the problem is covered or named as out of scope, and no two parts contradict each other.
3. **Propose.** State the approach in a short paragraph, then send the proposals that define it. Cover the whole problem in the first round, at a coarse level. Aim for 4 to 10 proposals, and put first the one that would change the most of the approach if rejected. Leave finer choices for later rounds. End the first round with the reply table.
4. **Revise.** Apply the feedback to the whole approach before you write the next round. Start your reply with one line that says how you read the feedback and which proposals are still open. Then restate the approach if it changed, and send every open proposal with any new ones. Done when no proposal is open and no remaining choice would change the approach.
5. **Confirm the shared understanding.** Check all decisions together against the whole problem. If they conflict, return to step 4. Otherwise write the outcome, the approach, the decisions, and what is out of scope, then stop.

Keep the approach coherent:

- Make each alternative work with the rest of the approach. If choosing it changes other parts, say which.
- If feedback contradicts a decision, name the conflict and propose one resolution for both. Reopen the decision if needed.
- Propose only choices that would change the approach. List smaller ones under the approach as assumptions, without asking about them.
- If a round opens more proposals than it settles, or contradictions keep appearing, stop adding detail. Go back to step 2 and propose a simpler approach that removes the conflict.

Round format:

```markdown
**Approach.** <one paragraph that answers the whole problem>

**Assumptions.** <smaller choices you made, if any>

**<number>. <what you propose>**

*<short question, such as "Why not a survey?">* <rationale>

Alternatives:
- A. <option, and what else it changes>
- B. <option, and what else it changes>
```

Example, with one of its proposals:

```markdown
**Approach.** Find out why customers cancel by talking to the people who left, then fix the one cause that costs the most revenue. Interviews find the causes, billing data ranks them, and the product team tests one fix for a quarter.

**Assumptions.** Interviews are 30 minutes, by video call.

**1. Interview eight customers who cancelled in the last 90 days.**

*Why not a survey?* The cancellation form already shows what they chose. It does not show what led to the choice.

Alternatives:
- A. Survey everyone who cancelled this year. The survey then also ranks the causes, so billing data is not needed.
- B. Interview current customers who use the product less than before. The fix then targets prevention, and the test needs a usage measure.
```

Reading feedback:

- Accept terse replies and infer the intent.
- A comment on one proposal accepts the open proposals before it. Treat the ones after it as unread. You may rewrite or renumber those.
- Decisions keep their numbers.

Reply table:

| Reply | Meaning |
| --- | --- |
| `accept` | Accepts all proposals. |
| `accept, but not sure about 4` | Accepts 1 to 3. Leaves 4 open and the rest unread. |
| `3b` | Accepts 1 and 2, and picks alternative B for 3. Leaves the rest unread. |
