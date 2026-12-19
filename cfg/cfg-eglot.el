;;; cfg/cfg-eglot.el --- polyglot -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; eglot, the lsp client
;; has its moments, but I like it

;;; code:

(with-eval-after-load 'eglot
  (setopt eglot-send-changes-idle-time 0.5 ;; default=0.5
          eglot-ignored-server-capabilities
          '(:documentOnTypeFormattingProvider)))

(provide 'cfg-eglot)
;;; cfg-eglot.el ends here
