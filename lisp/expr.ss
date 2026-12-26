(define (println x)
  (display x)
  (newline))

; ' を付けると、計算せずにリストそのものになる
(define expr '(+ 1 (* 2 3)))

(define (eval-tree e)
  (cond ((number? e) e)
        ((eq? (car e) '+) (+ (eval-tree (cadr e)) (eval-tree (caddr e))))
        ((eq? (car e) '*) (* (eval-tree (cadr e)) (eval-tree (caddr e))))))

(define (show e)
  (if (number? e)
      (number->string e)
      (string-append "("
                     (show (cadr e))
                     " "
                     (symbol->string (car e))
                     " "
                     (show (caddr e))
                     ")")))

(println (eval-tree expr))
(println (show expr))

; 同じリストを、処理系の eval にも渡せる
(println (eval expr (environment '(rnrs))))

; 式はリストなので、プログラムで作り変えられる
(define rewritten (cons '* (cdr expr)))
(println rewritten)
(println (eval rewritten (environment '(rnrs))))

; eval-tree が知らない演算子を渡しても、エラーにならない
(println (eval-tree '(- 5 1)))
