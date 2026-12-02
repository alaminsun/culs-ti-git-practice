# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer:I represent an NFA using a struct containing states,
alphabet, start state, accepting states, and transitions.
Each transition contains a collection of possible next states.

A converted DFA state is represented by a tuple of NFA
states in a consistent order. I did not need to change
Task 1 because its representation supports tuple states.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer:Each DFA state represents a subset of the NFA states.
Each NFA state can either be included in a subset or not.

Therefore, an NFA with n states has 2^n possible subsets,
including the empty subset. This is an upper bound because
some subsets may not be reachable from the initial state.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer:The DFA must remember the last three symbols of the input.
Each symbol can be either a or b, giving 2^3 = 8
possible combinations.

All eight combinations are reachable and distinguishable.
For any two different combinations, a suitable suffix
can move a differing symbol to the third position
from the end.

For example, the words "aaa" and "aba" can be
distinguished by the suffix "b". The word "aaab"
is accepted, while "abab" is rejected.

Therefore, the DFA requires at least eight states.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer:There are 2^4 = 16 possible subsets, but only 8
are reachable. Therefore, 8 subsets are never reached.

The initial state is q0, and q0 has a self-loop
on both a and b. Consequently, every reachable
subset always contains q0.

The eight subsets that do not contain q0
are unreachable.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The epsilon-closure of a set of states includes the
original states and all states reachable through
epsilon-transitions without consuming any input.

In nfa-accepts?, I apply epsilon-closure to the initial
state and after processing each input symbol.

In nfa->dfa, I apply epsilon-closure when creating the
initial subset and after each transition to a new subset.

Sources and help used (if any):
- Course materials and assignment README files.
- ChatGPT (OpenAI): guidance on NFA implementation,
  subset construction, epsilon-closure, Janet code,
  debugging, and theoretical explanations.