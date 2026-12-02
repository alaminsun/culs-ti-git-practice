# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer:Yes, the command language is regular because it consists
of fixed keywords, character patterns, repetitions,
and optional parts in a fixed order.

A PEG is useful because it can recognize commands
and extract structured values using captures,
making the parser easier to read and maintain.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer:This is a semantic problem, not a syntax problem.
The date follows the required YYYY-MM-DD format.

Calendar validation should be performed in the
application or business logic after parsing.
This keeps the grammar simple and separates
syntax from semantic validation.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: If the Nh alternative matches 1h first, PEG commits
to that successful alternative. The remaining 30m
causes the full-line match to fail.

Trying NhMm first avoids this problem. In my
implementation, the word-end rule also prevents
Nh from matching only a prefix of 1h30m.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG uses ordered choice and always selects the first
successful alternative. Therefore, a single input
cannot produce two different parsing results.

In exchange, alternatives are order-dependent,
and PEG gives up the ability to represent multiple
valid interpretations of the same input.

Sources and help used (if any):
- Course materials and assignment README files.
- Janet PEG documentation.
- ChatGPT (OpenAI): step-by-step guidance, example code,
  grammar implementation, debugging, and explanations
  of theoretical questions.