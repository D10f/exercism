(ns cars-assemble)

(defn production-rate
  "Returns the assembly line's production rate per hour,
   taking into account its success rate"
  [speed]
  (cond (=  speed 10) (* 221 10    0.77)
        (=  speed  9) (* 221 9     0.80)
        (>= speed  5) (* 221 speed 0.90)
        (>= speed  1) (* 221 speed)
        (=  speed  0) 0
    )
  )

(defn working-items
  "Calculates how many working cars are produced per minute"
  [speed]
  (int (/ (production-rate speed) 60))
  )
