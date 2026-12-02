# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer:I represent a DFA using a struct containing :states (Q),
:alphabet (Σ), :transitions (δ), :start (q₀), and :accepting (F).
I use keywords for states, byte numbers for alphabet symbols,
and nested structs for transitions. I chose this representation
because it is simple, readable, and reusable for different DFAs.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer:The empty word contains zero occurrences of a, and zero is
even. Therefore, even-as remains in the accepting state :even.

For div-by-3, the empty word represents zero, which is divisible
by 3. Therefore, it remains in the accepting state :r0.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer:I can complete exactly-ab by adding a dead state qD.
The missing transitions are q0 on b, q1 on a,
and q2 on both a and b. All of these lead to qD.
The dead state loops to itself on both a and b.

Rejecting a byte outside the alphabet returns false,
while raising an error interrupts the program.
Rejecting is consistent with the definition of a language
because words containing symbols outside Σ are not in Σ*.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer:
The three states represent the possible remainders 0, 1,
and 2 when dividing a number by 3. All three states are
reachable and distinguishable.

For r0 and r1, the word "0" is accepted from r0
but rejected from r1.

For r0 and r2, the word "0" is accepted from r0
but rejected from r2.

For r1 and r2, the word "1" is accepted from r1
but rejected from r2.

Since every pair of states is distinguishable,
the DFA cannot have fewer than three states.
Sources and help used (if any):
- Course materials and assignment README files.
- ChatGPT (OpenAI): step-by-step guidance, example Janet
  implementations, debugging, and explanations of DFA theory.
