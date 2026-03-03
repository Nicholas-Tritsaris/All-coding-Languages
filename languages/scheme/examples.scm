(display "Hello, World!")

; Variables
(define name "Scheme")
(define number 42)

; Functions
(define (add a b)
  (+ a b))

(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; List operations
(define my-list (list 1 2 3 4 5))
(car my-list)
(cdr my-list)

; Lambda
(define square (lambda (x) (* x x)))

; Map and filter
(map square '(1 2 3 4 5))
(filter (lambda (x) (> x 3)) '(1 2 3 4 5))