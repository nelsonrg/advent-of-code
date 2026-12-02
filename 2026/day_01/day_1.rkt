#lang racket
(define (read-numbers-from-file filename)
  (call-with-input-file filename
    (lambda (port)
           (for/list ([line (in-lines port 'any)]
                      #:when (non-empty-string? (string-trim line)))
             (string->number (string-trim line))))))
(define (get-counts items)
  (sort (hash->list
         (for/fold ([acc (hash)])
                   ([item items])
           (hash-update acc item add1 0)))
        >
        #:key cdr))
(define ids (read-numbers-from-file "input.txt"))
(define counts (get-counts ids))
(define part-1 (for/fold ([acc 1])
                         ([cnt (in-list (take counts 3))])
                 (* acc (car cnt))))
(display "Part 1: ")
(display part-1)
(newline)
(define part-2 (for/fold ([acc 1])
                         ([cnt (in-list (take (sort counts < #:key cdr) 3))])
                 (* acc (car cnt))))
(display "Part 2: ")
(display part-2)
(newline)
