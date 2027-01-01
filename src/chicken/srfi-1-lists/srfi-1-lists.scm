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

(define-library (srfi :1)

  (import (scheme base)
          (scheme cxr)
          (srfi 1))

  (export cons list
          xcons cons* make-list list-tabulate
          list-copy circular-list iota
          pair? null?
          proper-list? circular-list? dotted-list?
          not-pair? null-list?
          list=
          car cdr
          caar cadr cdar cddr
          caaar caadr cadar caddr
          cdaar cdadr cddar cdddr
          caaaar caaadr caadar caaddr
          cadaar cadadr caddar cadddr
          cdaaar cdaadr cdadar cdaddr
          cddaar cddadr cdddar cddddr
          list-ref
          first second third fourth fifth
          sixth seventh eighth ninth tenth
          car+cdr
          take drop
          take-right drop-right
          take! drop-right!
          split-at split-at!
          last last-pair
          length length+
          append  concatenate  reverse
          append! concatenate! reverse!
          append-reverse append-reverse!
          zip unzip1 unzip2 unzip3 unzip4 unzip5
          count
          map for-each
          fold unfold pair-fold reduce
          fold-right unfold-right pair-fold-right reduce-right
          append-map append-map!
          map! pair-for-each filter-map map-in-order
          filter  partition  remove
          filter! partition! remove!
          member memq memv
          find find-tail
          any every
          list-index
          take-while drop-while take-while!
          span break span! break!
          delete  delete-duplicates
          delete! delete-duplicates!
          assoc assq assv
          alist-cons alist-copy
          alist-delete alist-delete!
          lset<= lset= lset-adjoin
          lset-union lset-union!
          lset-intersection lset-intersection!
          lset-difference lset-difference!
          lset-xor lset-xor!
          lset-diff+intersection lset-diff+intersection!
          set-car! set-cdr!))

(define-library (srfi :1 lists)

  (import (srfi :1))

  (export cons list
          xcons cons* make-list list-tabulate
          list-copy circular-list iota
          pair? null?
          proper-list? circular-list? dotted-list?
          not-pair? null-list?
          list=
          car cdr
          caar cadr cdar cddr
          caaar caadr cadar caddr
          cdaar cdadr cddar cdddr
          caaaar caaadr caadar caaddr
          cadaar cadadr caddar cadddr
          cdaaar cdaadr cdadar cdaddr
          cddaar cddadr cdddar cddddr
          list-ref
          first second third fourth fifth
          sixth seventh eighth ninth tenth
          car+cdr
          take drop
          take-right drop-right
          take! drop-right!
          split-at split-at!
          last last-pair
          length length+
          append  concatenate  reverse
          append! concatenate! reverse!
          append-reverse append-reverse!
          zip unzip1 unzip2 unzip3 unzip4 unzip5
          count
          map for-each
          fold unfold pair-fold reduce
          fold-right unfold-right pair-fold-right reduce-right
          append-map append-map!
          map! pair-for-each filter-map map-in-order
          filter  partition  remove
          filter! partition! remove!
          member memq memv
          find find-tail
          any every
          list-index
          take-while drop-while take-while!
          span break span! break!
          delete  delete-duplicates
          delete! delete-duplicates!
          assoc assq assv
          alist-cons alist-copy
          alist-delete alist-delete!
          lset<= lset= lset-adjoin
          lset-union lset-union!
          lset-intersection lset-intersection!
          lset-difference lset-difference!
          lset-xor lset-xor!
          lset-diff+intersection lset-diff+intersection!
          set-car! set-cdr!))
