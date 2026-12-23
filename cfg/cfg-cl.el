;;; cfg/cfg-cl.el --- Common Lisp -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; set this up back when I was learning CL
;; I was using Practical Common Lisp as the book
;;
;; Anyway, this just configures SLIME with 1 piece of convenience

;;; code:
(use-package slime)
(slime-setup '(slime-fancy slime-quicklisp slime-asdf slime-mrepl))
(setq inferior-lisp-program "sbcl")

;; recognize .cl as common lisp
(add-to-list 'auto-mode-alist '("\\.cl\\'" . lisp-mode))

;; connect to slime on start
(add-to-list 'auto-mode-alist '("\\.cl\\'" . lisp-mode))
(defun my/slime-auto-start ()
  (unless (slime-connected-p)
    (save-selected-window
      (slime))))
(add-hook 'slime-mode-hook #'my/slime-auto-start)

(provide 'cfg-cl)
;;; cfg-cl.el ends here
