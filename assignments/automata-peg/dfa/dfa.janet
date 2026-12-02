# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.


(defn accepts?
  "True when dfa accepts input, false otherwise."
  [dfa input]

  (var state (get dfa :start))

  (each byte input
    (when state
      (if (find (fn [symbol] (= symbol byte))
                (get dfa :alphabet))
        (do
          (def row (get (get dfa :transitions) state))
          (set state (if row (get row byte) nil)))
        (set state nil))))

  (if state
    (not (nil? (find (fn [s] (= s state))
                     (get dfa :accepting))))
    false))



(defn complete?
  "True when dfa has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var result true)

  (each state (get dfa :states)
    (each byte (get dfa :alphabet)
      (def row (get (get dfa :transitions) state))
      (when (or (nil? row) (nil? (get row byte)))
        (set result false))))

  result)
  

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:even :odd]
   :alphabet [97 98]
   :start :even
   :accepting [:even]
   :transitions
     {:even {97 :odd 98 :even}
      :odd  {97 :even 98 :odd}}})


# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet [48 49]
   :start :r0
   :accepting [:r0]
   :transitions
     {:r0 {48 :r0 49 :r1}
      :r1 {48 :r2 49 :r0}
      :r2 {48 :r1 49 :r2}}})



# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :accepting [:q2]
   :transitions
     {:q0 {97 :q1 98 :q0}
      :q1 {97 :q1 98 :q2}
      :q2 {97 :q1 98 :q0}}})



# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :accepting [:q2]
   :transitions
     {:q0 {97 :q1}
      :q1 {98 :q2}
      :q2 {}}})
