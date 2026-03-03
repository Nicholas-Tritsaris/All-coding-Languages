#lang racket

(display "Hello, World!")

; Variables
(define name "Racket")
(define number 42)

; Functions
(define (add a b)
  (+ a b))

; Recursion
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; Lists
(define my-list '(1 2 3 4 5))
(car my-list)
(cdr my-list)

; Map
(map (lambda (x) (* x 2)) '(1 2 3 4 5))

; Structs
(struct point (x y))
(define p (point 3 4))