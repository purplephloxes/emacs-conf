;;; cfg/cfg-info.el --- Texinfo -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; Realized I should set this up for reading SICP
;; As for why it's not in the SICP config file?
;; Well Texinfo is a widely used format.
;;
;; texfrag is for rendering LaTeX w/ AUCTeX

;;; code:

(use-package texfrag)
(add-hook 'Info-mode-hook
          (lambda ()
            (texfrag-mode 1)
            (setq-local texfrag-comments-only nil)))

(provide 'cfg-info)
;;; cfg-info.el ends here
