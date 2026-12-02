# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)


(defn move [nfa states byte]
  (def next-states @[])

  (each state states
    (def row (get (get nfa :transitions) state))

    (when row
      (each target (or (get row byte) [])
        (unless (find (fn [s] (= s target)) next-states)
          (array/push next-states target)))))

  next-states)


(defn epsilon-closure [nfa states]
  (def result @[])
  (def epsilon (or (get nfa :epsilon) {}))

  (each state states
    (unless (find (fn [s] (= s state)) result)
      (array/push result state)))

  (var index 0)

  (while (< index (length result))
    (def current (get result index))

    (each target (or (get epsilon current) [])
      (unless (find (fn [s] (= s target)) result)
        (array/push result target)))

    (set index (+ index 1)))

  result)



(defn nfa-accepts?
  "True when nfa accepts input, false otherwise."
  [nfa input]

  (var current
    (epsilon-closure nfa [(get nfa :start)]))

  (each byte input
    (if (find (fn [symbol] (= symbol byte))
              (get nfa :alphabet))
      (set current
        (epsilon-closure nfa (move nfa current byte)))
      (set current [])))

  (not (nil?
    (find
      (fn [state]
        (find (fn [s] (= s state))
              (get nfa :accepting)))
      current))))




(defn subset-key [nfa states]
  (def ordered @[])

  (each state (get nfa :states)
    (when (find (fn [s] (= s state)) states)
      (array/push ordered state)))

  (apply tuple ordered))

(defn accepting-subset? [nfa states]
  (not (nil?
    (find
      (fn [state]
        (find (fn [s] (= s state))
              (get nfa :accepting)))
      states))))

(defn nfa->dfa
  "Convert an NFA into an equivalent DFA using subset construction."
  [nfa]

  (def alphabet (get nfa :alphabet))
  (def start
    (subset-key nfa
      (epsilon-closure nfa [(get nfa :start)])))

  (def states @[start])
  (def accepting @[])
  (def transitions @{})
  (def seen @{})

  (put seen start true)

  (var index 0)

  (while (< index (length states))
    (def current (get states index))
    (def row @{})

    (when (accepting-subset? nfa current)
      (array/push accepting current))

    (each byte alphabet
      (def next-state
        (subset-key nfa
          (epsilon-closure nfa
            (move nfa current byte))))

      (put row byte next-state)

      (unless (get seen next-state)
        (put seen next-state true)
        (array/push states next-state)))

    (put transitions current row)
    (set index (+ index 1)))

  {:states states
   :alphabet alphabet
   :start start
   :accepting accepting
   :transitions transitions})


# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.

(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet [97 98]
   :start :q0
   :accepting [:q3]
   :transitions
     {:q0 {97 [:q0 :q1] 98 [:q0]}
      :q1 {97 [:q2] 98 [:q2]}
      :q2 {97 [:q3] 98 [:q3]}
      :q3 {97 [] 98 []}}})


# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.

(def ends-with-ab-nfa
  {:states [:p0 :p1 :p2]
   :alphabet [97 98]
   :start :p0
   :accepting [:p2]
   :transitions
     {:p0 {97 [:p0 :p1] 98 [:p0]}
      :p1 {97 [] 98 [:p2]}
      :p2 {97 [] 98 []}}})


# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.

(def a-star-b-star
  {:states [:s0 :s1]
   :alphabet [97 98]
   :start :s0
   :accepting [:s1]
   :transitions
     {:s0 {97 [:s0]}
      :s1 {98 [:s1]}}
   :epsilon
     {:s0 [:s1]}})


(def a-plus-or-b-plus
  {:states [:t0 :t1 :t2 :t3 :t4]
   :alphabet [97 98]
   :start :t0
   :accepting [:t3 :t4]
   :transitions
     {:t0 {}
      :t1 {97 [:t3]}
      :t2 {98 [:t4]}
      :t3 {97 [:t3]}
      :t4 {98 [:t4]}}
   :epsilon
     {:t0 [:t1 :t2]}})

