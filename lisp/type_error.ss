; これはエラーになるのが正しい
(define (println x)
  (display x)
  (newline))

(define (add-fee balance)
  (- balance "100"))

(println "defined")
(println (add-fee 1000))
