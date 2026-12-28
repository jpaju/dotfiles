---
name: writing
description: Always load before writing or editing text that other people will read, such as documents, RFCs, plans, tickets, status updates and messages.
---

Write for another person, the way a person would: in plain language, without corporate speak, jargon or sales talk. The goal is text that is concise and easy to understand, where every sentence tells the reader something useful. Explain things in an order the reader can follow, include only what they need, and give each detail enough context to make sense.

## Structure

Decide what you want the reader to take away before writing anything, then work backwards to what they need to know to get there.

Explain it top-down and breadth-first: start with the whole, cover its main parts, and only then go deeper into any of them. The reader should know what a part belongs to before reading about it. This applies to the order of sections, of paragraphs, and of sentences within a paragraph.

AI agents tend to go depth-first. They pick one part, often their latest finding, and follow it into the details before the reader has the whole picture. Watch for this in your own drafts.

## Detail

Keep the level of detail steady. Text is hard to follow when it keeps switching between levels, for example when a paragraph explaining an approach suddenly points to a line of code or a log entry. Put such details where the text has already reached their level, or leave them out.

Leaving details out is fine, and often makes the text better. AI agents tend to include everything they found because it's correct or related to the topic, but the reader has to work through all of it to find what matters. Include a detail when the reader needs it to understand the point being made, and leave out the rest.

When a detail does belong, first give enough context for the reader to know what it is and why it matters. How much that takes depends on what they already know.

## Wording

**Session knowledge**

- Write for someone who wasn't in the session. Agents often assume otherwise without noticing: they mention things that were never introduced, describe changes from a version the reader never saw, or argue against options that only came up in the discussion
- Read the text as someone seeing the topic for the first time, and fix what doesn't make sense
- Describe things by what they are, instead of by who they belong to. Words like "our" and "your" only make sense to a reader who knows who is writing and to whom

**Headings**

- Use short, common labels, as in a table of contents
- Example: "Current state" instead of "How pricing works today"

**Names**

- Call things by their real name and keep to it
- Example: if Linear calls it an issue, don't switch between "issue", "ticket" and "task"
- Use an abbreviation only if the user has used it or it's commonly known. Don't invent new ones

**Sources and certainty**

- State facts plainly, without describing how you found them
- Example: "Refunds are calculated after delivery" instead of "Based on reading the code, refunds appear to be calculated after delivery"
- If something is uncertain and that matters to the reader, say so once, where it matters
- Leave out remarks about your own knowledge limits, such as "as of my last update" or "I couldn't find information on this"

**Punctuation and formatting**

- Don't join clauses with dashes or semicolons. Use a period, a comma or a connecting word
- Use bold sparingly, for labels or the one thing the reader must not miss

**AI phrases**

- Avoid words and phrases that AI agents overuse. Rephrase with the plain words a colleague would use when speaking
  - Known ones: "load-bearing", "gated", "minted", "lands on", "delve", "pivotal", "testament", "foster"
- Say what something is and stop, without adding what it isn't. Keep the contrast only if the reader would otherwise assume the opposite
  - Example: "The total is calculated per order" instead of "The total is calculated per order, not per item"

## Process

Adapt this to the length of the text. Something short, such as a status update, can go straight to a draft.

1. Settle who the reader is and what they already know. This can often be inferred from the context, but then tell the user what you assumed. If it can't be inferred, ask
2. Agree on the main points and the structure with the user before writing the text. The main points are what the text as a whole should communicate, and what each section should
3. Write only what has been agreed. Leave the other sections as placeholders and fill them in when the user asks. Agents tend to write out everything that was discussed, which leaves the user with a long text they never agreed to
4. After an edit, check that the rest of the text still makes sense. A change in one place can make another place outdated or contradictory
