(define (println x)
  (display x)
  (newline))

(define ops '((deposit 500) (withdraw 2000) (withdraw 300)))

; (1) クロージャで残高を隠し、set! で書き換える
(define (make-account balance)
  (define (deposit amount)
    (if (<= amount 0)
        #f
        (begin (set! balance (+ balance amount))
               #t)))
  (define (withdraw amount)
    (if (or (<= amount 0) (> amount balance))
        #f
        (begin (set! balance (- balance amount))
               #t)))
  (define (get-balance)
    balance)
  ; 名前を受け取り、対応する関数を返す
  (lambda (name)
    (cond ((eq? name 'deposit) deposit)
          ((eq? name 'withdraw) withdraw)
          ((eq? name 'balance) get-balance))))

(define account (make-account 1000))

(for-each
 (lambda (op)
   (let* ((name (car op))
          (amount (cadr op))
          (ok ((account name) amount)))
     (display name)
     (display " ")
     (display amount)
     (display (if ok ": 成功 残高 " ": 失敗 残高 "))
     (println ((account 'balance)))))
 ops)

; 別に作った口座は、別の balance を覚えている
(define other (make-account 1000))
((other 'withdraw) 100)
(println ((account 'balance)))
(println ((other 'balance)))

; (2) 書き換えない版：今の残高と操作から、次の残高を返す
(define (apply-op balance op)
  (let ((name (car op))
        (amount (cadr op)))
    (cond ((<= amount 0) balance)
          ((eq? name 'deposit) (+ balance amount))
          ((> amount balance) balance)
          (else (- balance amount)))))

(println (fold-left apply-op 1000 ops))
