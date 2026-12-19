;;; cfg/cfg-cc.el --- C/C++ modes -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; I had C-c . ellemtel RET memorized
;; that was how I realized I needed a config
;;
;; in that old config, the comment was auto ellemtel
;; hence the comment in the init.el

;;; code:

(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)
(setq c-default-style '((other . "ellemtel")))

(provide 'cfg-cc)
;;; cfg-cc.el ends here
