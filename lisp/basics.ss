; 値を表示して改行する
(define (println x)
  (display x)
  (newline))

; 括弧の先頭が「何をするか」、残りが引数
(println (+ 1 (* 2 3)))

; 名前を付ける
(define balance 1000)
(println balance)

; if は値を返す
(println (if (> balance 0) "plus" "zero"))

; lambda は名前のない関数
(define double (lambda (n) (* n 2)))
(println (double 21))

; 関数を引数として受け取る関数
(define (apply-twice f x)
  (f (f x)))
(println (apply-twice double 5))

; 関数を返す関数
(define (make-adder n)
  (lambda (x) (+ x n)))
(define add-fee (make-adder 100))
(println (add-fee 1000))
