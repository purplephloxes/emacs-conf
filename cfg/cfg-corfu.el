;;; cfg/cfg-corfu.el --- corfu config -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; it does the completion box stuff
;; very shrimple, just like me fr (not at all)

;;; code:
(use-package corfu)
(setq corfu-auto t)
(setq corfu-auto-delay 0.1)
(setq corfu-auto-prefix 1)
(global-corfu-mode 1)

(provide 'cfg-corfu)
;;; cfg-corfu.el ends here
