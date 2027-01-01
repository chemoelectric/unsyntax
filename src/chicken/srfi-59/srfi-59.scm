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

(define-library (srfi 59)

  (export program-vicinity
          library-vicinity
          implementation-vicinity
          user-vicinity
          home-vicinity
          in-vicinity
          sub-vicinity
          make-vicinity
          pathname->vicinity)

  (import (scheme base)
          (scheme process-context)
          (chicken platform)
          (chicken process-context))

  (begin

    (define windows?
      (eq? (software-type) 'windows))

    (define dir-sep
      (if windows? #\\ #\/))

    (define (sep-char? ch)
      (or (char=? ch #\/)
          (and windows? (char=? ch #\\))))

    (define (ensure-trailing-sep dir)
      (let ((len (string-length dir)))
        (if (or (zero? len)
                (sep-char? (string-ref dir (- len 1))))
          dir
          (string-append dir (string dir-sep)))))

    (define (windows-drive-or-abs? path)
      (let ((len (string-length path)))
        (and (not (zero? len))
             (or (sep-char? (string-ref path 0))
                 (and windows?
                      (<= 2 len)
                      (char=? (string-ref path 1) #\:))))))

    (define (extract-directory path)
      (let loop ((i (- (string-length path) 1)))
        (cond
          ((= i -1) #f)
          ((sep-char? (string-ref path i))
           (string-copy path 0 (+ i 1)))
          ((and windows?
                (= i 1)
                (char=? (string-ref path 1) #\:))
           (string-copy path 0 2))
          (else (loop (- i 1))))))

    (define (program-vicinity)
      (let ((p (program-name)))
        (if p (pathname->vicinity p) "")))

    (define (library-vicinity)
      (ensure-trailing-sep
       (or (get-environment-variable "SCHEME_LIBRARY_PATH")
           (car (repository-path)))))

    (define (implementation-vicinity)
      (ensure-trailing-sep (installation-repository)))

    (define (user-vicinity)
      "")

    (define (home-vicinity)
      (let ((h (or (get-environment-variable "HOME")
                (and windows?
                     (get-environment-variable "USERPROFILE")))))
        (and h (ensure-trailing-sep h))))

    (define (in-vicinity vicinity filename)
      (if (and (string=? vicinity (user-vicinity))
               (windows-drive-or-abs? filename))
        filename
        (string-append vicinity filename)))

    (define (sub-vicinity vicinity name)
      (string-append (ensure-trailing-sep vicinity)
                     (ensure-trailing-sep name)))

    (define (make-vicinity dir-path)
      (ensure-trailing-sep dir-path))

    (define (pathname->vicinity path)
      (let ((dir (extract-directory path)))
        (if dir
          (ensure-trailing-sep dir)
          "")))

    ))

(define-library (srfi :59)
  (import (srfi 59))
  (export program-vicinity
          library-vicinity
          implementation-vicinity
          user-vicinity
          home-vicinity
          in-vicinity
          sub-vicinity
          make-vicinity
          pathname->vicinity))

(define-library (srfi :59 vicinities)
  (import (srfi 59))
  (export program-vicinity
          library-vicinity
          implementation-vicinity
          user-vicinity
          home-vicinity
          in-vicinity
          sub-vicinity
          make-vicinity
          pathname->vicinity))
