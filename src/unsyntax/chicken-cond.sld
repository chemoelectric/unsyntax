;; Copyright © Barry Schwartz (2027).

;; This file is part of Unsyntax.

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

(define-library (unsyntax chicken-cond)
  (cond-expand
    (chicken-6
     (export |chicken-cond b8d11c95-a074-4dbc-882d-60843e5d0a45|
             =>)
     (import (scheme base))
     (begin
       (define-syntax =>
         (syntax-rules ()
           ((_ . args)
            (syntax-error "invalid use of auxiliary syntax" '=>))))
       (define-syntax |chicken-cond b8d11c95-a074-4dbc-882d-60843e5d0a45|
      (syntax-rules (=>)
        ((_ (test => proc) . rest)
         (let ((t test))
           (if t
             (proc t)
             (|chicken-cond b8d11c95-a074-4dbc-882d-60843e5d0a45|
              . rest))))
        ((_ (test . expr))
         (when test
           (begin (if #f #f) . expr)))
        ((_) #f)))
       ))
    (else)))
