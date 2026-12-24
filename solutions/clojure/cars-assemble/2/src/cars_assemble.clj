(ns cars-assemble)

(def cars-per-hour 221)

(defn production-rate
  "Returns the assembly line's production rate per hour,
   taking into account its success rate"
  [speed]
  (condp <= speed
      10 (* cars-per-hour speed 0.77)
       9 (* cars-per-hour speed 0.80)
       5 (* cars-per-hour speed 0.90)
       1 (* cars-per-hour speed 1.00)
       0                              ; <-- else/default case
    )
  )

(defn working-items
  "Calculates how many working cars are produced per minute"
  [speed]
  (int (/ (production-rate speed) 60))
  )
