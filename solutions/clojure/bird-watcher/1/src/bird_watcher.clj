(ns bird-watcher)

(def last-week [0 2 5 3 7 8 4])

(defn today [birds]
  (peek birds))

(defn inc-bird [birds]
  (def last (- (count birds) 1))
  (assoc birds last (inc (get birds last)))
  )

(defn day-without-birds? [birds]
  (not (every? pos? birds))
  )

(defn n-days-count [birds n]
  (reduce + (take n birds))
  )

(defn busy-days [birds]
  (count (filter (defn gt5 [n] (>= n 5)) birds))
  )

(defn odd-week? [birds]
  (and
    (every? (defn _ [n] (= n 1)) (take-nth 2 birds))
    (every? (defn _ [n] (= n 0)) (take-nth 2 (drop 1 birds)))
  ))
