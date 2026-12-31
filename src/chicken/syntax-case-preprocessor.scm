#!/usr/bin/env -S csi -s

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
        (scheme file)
        (scheme process-context)
        (scheme write)
        (chicken condition)
        (chicken port)
        (chicken read-syntax)
        (chicken syntax)
        (chicken pretty-print))

(define *synclines?* (make-parameter #f))

(define (read-syntax-datum port prefix)
  (let-values (((line col) (port-position port)))
    (let ((datum (read-with-source-info port)))
      (if (eof-object? datum)
        (abort
         (make-composite-condition
          (make-property-condition
           'exn
           'message (string-append "unexpected end of file after "
                                   prefix)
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

(define (skip-whitespace-and-comments port)
  (let loop ()
    (let ((ch (peek-char port)))
      (cond
        ((eof-object? ch) #f)
        ((char-whitespace? ch)
         (read-char port)
         (loop))
        ((char=? ch #\;)
         (let skip-line ()
           (let ((c (read-char port)))
             (when (and (char? c) (not (char=? c #\newline)))
               (skip-line))))
         (loop))
        ((char=? ch #\#)
         ;; Peek ahead without consuming '#' unless it starts #| or #;
         #f)
        (else #f)))))

(define (emit-line-directive line filename out)
  (display "#line " out)
  (write line out)
  (when (string? filename)
    (display " " out)
    (write filename out))
  (newline out))

(define (preprocess-port in out filename)
  (let loop ()
    (skip-whitespace-and-comments in)
    (let-values (((line col) (port-position in)))
      (let ((form (read-with-source-info in)))
        (unless (eof-object? form)
          (when (*synclines?*)
            (emit-line-directive line filename out))
          (pretty-print form out)
          (loop))))))

(define (main2 args)
  (let ((count (length args)))
    (case count
      ((0)
       (preprocess-port (current-input-port) (current-output-port) #f))
      ((1)
       (let ((infile (car args)))
         (call-with-input-file infile
           (lambda (in)
             (set! (port-name in) infile)
             (preprocess-port in (current-output-port) infile)))))
      ((2)
       (let ((infile (car args))
             (outfile (cadr args)))
         (call-with-input-file infile
           (lambda (in)
             (set! (port-name in) infile)
             (call-with-output-file outfile
               (lambda (out)
                 (preprocess-port in out infile)))))))
      (else
       (display "Usage: " (current-error-port))
       (display (car (command-line)) (current-error-port))
       (display " [-s|--synclines]" (current-error-port))
       (display " [input.scm [output.scm]]\n" (current-error-port))
       (exit #f)))))

(define (main args)
  (let* ((count (length args))
         (synclines? (and (<= 1 count)
                          (or (string=? (car args) "-s")
                              (string=? (car args) "--synclines")))))
    (when synclines?
      (set! args (cdr args)))
    (parameterize ((*synclines?* synclines?))
      (main2 args))))

(main (cdr (command-line)))
