;;; cfg/cfg-f90.el --- Fortran -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; Fortran is actually really cool
;; F90+ that is, F77 is not fun
;; But I've been reading Modern Fortran by Milan Curic
;;
;; Don't even get me started about Functional Fortran

;;; code:

(add-hook 'f90-mode-hook #'eglot-ensure)

(provide 'cfg-f90)
;;; cfg-f90.el ends here
