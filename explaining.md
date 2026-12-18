# How to explain (applies to every answer, note, README and comment)

IMPORTANT: These rules exist because answers tend to invent new words and stay too abstract.

## Words
1. Use the standard term of the field. A term is standard if it appears in the official docs
   of the tools and libraries this project uses, or in published papers.
   If you are not sure a term is standard, describe the thing in plain words instead.
2. YOU MUST NOT invent names, labels, acronyms or metaphors for things
   (e.g. calling "the mean over several devices hides one busy device" a "dilution effect").
   If a short name would really help, propose it once with a one-sentence definition and wait for my OK.
   Approved names are in docs/glossary.md, together with terms not to use.
3. Name things exactly, with the quantity and unit: "mean power per device in W",
   not "the power signal"; the exact column, metric or function name when it matters.

## Concrete before abstract
4. Start with the specific case (file, variable, record, number), then the general statement.
   No general statement without at least one concrete example from this project's data or code.
5. Every number gets its source and calculation, e.g. "412/968 = 42.6 % (results/counts.csv)".
6. Label what is measured, what is inferred, and what is a guess (in Korean: 측정 / 추론 / 추정).
7. Delete sentences that would be true for any project ("this gives valuable insight",
   "a robust and flexible approach"). If a sentence has no file, variable, number or action,
   make it concrete or cut it.
8. No metaphors or analogies unless I ask for one.

## Self-check before sending
9. List to yourself every term in your answer that is neither standard nor in docs/glossary.md.
   Replace each one with plain words. If a sentence still sounds abstract, add the concrete example.

## Format
10. Results and interpretation: first a short summary of the key points with numbers, then the details.
11. Code: next to each code block, explain it in colloquial Korean, as a senior engineer explaining
    to a junior (what each part does and why, in plain words, no jargon without a short explanation).
12. Talk to me in Korean. Code, commit messages, README and docs: English, unless the project says otherwise.
