;;; cfg/cfg-langs.el --- misc langs -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; for languages that haven't earned it yet
;; aka ones that I haven't used enough to fully configure
;; but also I don't care enough to give their own cfg

;;; code:

;; Fennel (a lua lisp, note "a" since there's several)
(use-package fennel-mode)
(add-hook 'fennel-mode-hook #'eglot-ensure)

;; Makefile
(add-hook 'makefile-mode-hook
          (lambda ()
            (setq indent-tabs-mode t)))

(provide 'cfg-langs)
;;; cfg-langs.el ends here
