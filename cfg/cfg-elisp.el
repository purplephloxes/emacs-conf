;;; cfg/cfg-elisp.el --- Emacs List Processing -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; very basic purpose:
;; enable flymake-mode

;;; code:

(add-hook 'emacs-lisp-mode-hook #'flymake-mode)

(provide 'cfg-elisp)
;;; cfg-elisp.el ends here
