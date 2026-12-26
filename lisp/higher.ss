(define (println x)
  (display x)
  (newline))

; 全部の要素に f を適用した新しいリストを作る
(define (my-map f xs)
  (if (null? xs)
      '()
      (cons (f (car xs))
            (my-map f (cdr xs)))))

; keep? が真の要素だけを集める
(define (my-filter keep? xs)
  (cond ((null? xs) '())
        ((keep? (car xs)) (cons (car xs) (my-filter keep? (cdr xs))))
        (else (my-filter keep? (cdr xs)))))

; 左から順に、途中の値 acc に要素を取り込んでいく
(define (my-fold-left f acc xs)
  (if (null? xs)
      acc
      (my-fold-left f (f acc (car xs)) (cdr xs))))

(define numbers '(1 2 3 4 5))

(println (my-map (lambda (n) (* n 2)) numbers))
(println (map (lambda (n) (* n 2)) numbers))

(println (my-filter even? numbers))
(println (filter even? numbers))

(println (my-fold-left + 0 numbers))
(println (fold-left + 0 numbers))

; ループの構文がなくても、末尾の再帰で繰り返せる
(define (count-up n acc)
  (if (= n 0)
      acc
      (count-up (- n 1) (+ acc 1))))

(println (count-up 10000000 0))
