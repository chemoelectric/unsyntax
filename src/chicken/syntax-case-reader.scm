;; Copyright © Barry Schwartz (2026).

;; This file is part of unsyntax.

;; Permission is hereby granted, free of charge, to any person
;; obtaining a copy of this software and associated documentation files
;; (the "Software"), to deal in the Software without restriction,
;; including without limitation the rights to use, copy, modify, merge,
;; publish, distribute, sublicense, and/or sell copies of the Software,
;; and to permit persons to whom the Software is furnished to do so,
;; subject to the following conditions:

;; The above copyright notice and this permission notice (including the
;; next paragraph) shall be included in all copies or substantial
;; portions of the Software.

;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
;; EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
;; MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
;; NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS
;; BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN
;; ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
;; SOFTWARE.

(import (scheme base)
        (chicken condition)
        (chicken port)
        (chicken read-syntax)
        (chicken syntax))

(define (read-syntax-datum port prefix)
  (let-values (((line col) (port-position port)))
    (let ((datum (read-with-source-info port)))
      (if (eof-object? datum)
          (abort
           (make-composite-condition
            (make-property-condition
             'exn
             'message (string-append "unexpected end of file after " prefix)
             'arguments (list (port-name port) line col))
            (make-property-condition 'i/o)
            (make-property-condition 'syntax)))
          datum))))

;; #'〈datum〉 → (syntax 〈datum〉)
(set-sharp-read-syntax!
 #\'
 (lambda (port)
   (list 'syntax (read-syntax-datum port "#'"))))

;; #`〈datum〉 → (quasisyntax 〈datum〉)
(set-sharp-read-syntax!
 #\`
 (lambda (port)
   (list 'quasisyntax (read-syntax-datum port "#`"))))

;; #,〈datum〉 → (unsyntax 〈datum〉)
;; #,@〈datum〉 → (unsyntax-splicing 〈datum〉)
(set-sharp-read-syntax!
 #\,
 (lambda (port)
   (let ((next (peek-char port)))
     (if (and (char? next) (char=? next #\@))
       (begin
         (read-char port)
         (list 'unsyntax-splicing (read-syntax-datum port "#,@")))
       (list 'unsyntax (read-syntax-datum port "#,"))))))
