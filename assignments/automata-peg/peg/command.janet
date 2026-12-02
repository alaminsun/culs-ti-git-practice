# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.


(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")

      # End of a word
      :word-end (look (+ " " -1))

      # Digits and positive ID
      :digit (range "09")
      :id (number (* (range "19")
                     (any :digit)
                     :word-end) 10)

      # Time: HH:MM
      :hour (number
              (+ (* "2" (range "03"))
                 (* (range "01") :digit)) 10)

      :minute (number
                (* (range "05") :digit) 10)

      :time (/ (* :hour ":" :minute :word-end)
               ,(fn [h m]
                  {:hour h :minute m}))

      # Stop command
      :stop
        (+ (/ (* "stop" :word-end
                  :S "at" :word-end :S :time)
               ,(fn [time]
                  {:command :stop :time time}))

           (* "stop" :word-end
              (constant {:command :stop})))

      # Done command
      :done
        (/ (* "done" :word-end :S :id)
           ,(fn [id]
              {:command :done :id id}))

      # Match the entire input
      :main (* :_ (+ :stop :done) :_ -1)}))


(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
