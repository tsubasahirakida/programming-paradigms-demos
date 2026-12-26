(define (println x)
  (display x)
  (newline))

; 関数版：引数は、関数が呼ばれる前に全部計算される
(define (unless-function test value)
  (if test #f value))

; マクロ版：呼び出しの形そのものを、実行前に if に置き換える
(define-syntax my-unless
  (syntax-rules ()
    ((_ test body)
     (if test #f body))))

(println "function:")
(println (unless-function #t (begin (println "  body was evaluated") 1)))

(println "macro:")
(println (my-unless #t (begin (println "  body was evaluated") 1)))
