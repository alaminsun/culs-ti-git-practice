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

      # Tag parser
      :tag (* "#"
              (capture (some (+ (range "az") :digit "-")))
              :word-end)

      # Zero or more tags
      :tags (group (any (* :S :tag)))

      # Reserved keywords
      :reserved (* (+ "due" "at" "for") :word-end)

      # A single bare word
      :bare-word
        (* (not (+ "#" :reserved))
          (some (* (not (set " \"")) 1)))

      # Bare title with one or more words
      :bare-title
        (capture (* :bare-word
                    (any (* :S :bare-word))))

      
# Characters allowed inside quoted titles
:quoted-char
  (+ (* "\\\"" (constant "\""))
     (* "\\\\" (constant "\\"))
     (capture (* (not (set "\"\\")) 1)))

# Quoted title
:quoted-title
  (* "\""
     (% (some :quoted-char))
     "\""
     :word-end)

# Both title formats
:title (+ :quoted-title :bare-title)


      # Optional list range
      :list-range
        (+ (* "today" :word-end (constant :today))
          (* "week" :word-end (constant :week))
          (* "all" :word-end (constant :all)))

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
        
      # List command
      :list
        (+ (/ (* "list" :word-end
                  :S :list-range :tags)
              ,(fn [range-value tags]
                  {:command :list
                  :range range-value
                  :tags tags}))

          (/ (* "list" :word-end :tags)
              ,(fn [tags]
                  {:command :list
                  :tags tags})))

# Start command
:start
  (+ (/ (* "start" :word-end :S
            :title :tags
            :S "at" :word-end :S :time)
         ,(fn [title tags time]
            {:command :start
             :title title
             :tags tags
             :time time}))

     (/ (* "start" :word-end :S
            :title :tags)
         ,(fn [title tags]
            {:command :start
             :title title
             :tags tags})))


      # Match the entire input
      :main (* :_ (+ :stop :done :list :start) :_ -1)}))


(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
