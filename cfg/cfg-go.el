;;; cfg/cfg-go.el --- for psws -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; had to pick up go for psws (work)
;; psws = personal space weather station
;; thank goodness all i had to do was cgo
;;
;; fun fact: apparently the Pike fans consider Go to be not harmful
;; which I can't blame them, it is pretty minimal
;; also I don't hate Pike: I really wish Plan 9 made it
;; but they also hate on emacs, which fair, but cmon
;;
;; oh yea, the real reason for the config btw
;; you use tabs in Go (disgusting) (actually reasonable though)

;;; code:

(use-package go-mode)
(add-hook 'go-mode-hook #'eglot-ensure)
(add-hook 'go-mode-hook
          (lambda ()
            (setq indent-tabs-mode t)))

(provide 'cfg-go)
;;; cfg-go.el ends here
