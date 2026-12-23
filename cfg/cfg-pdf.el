;;; cfg/cfg-pdf.el --- pdf viewing -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; I'm a big fan of viewing pdfs in emacs
;; After all, it's a fundamental piece of my LaTeX editing experience
;;
;; Using pdf-tools & co., but emureader might be worthy
;; Alas, emureader doesn't seem to be as good for LaTeX workflows

;;; code:

(use-package pdf-tools)

(pdf-tools-install)
(add-hook 'pdf-view-mode-hook #'pdf-view-roll-minor-mode)

(setq pdf-view-use-scaling nil)

(use-package saveplace-pdf-view
  :after pdf-tools)
(save-place-mode 1)

(provide 'cfg-pdf)
;;; cfg-pdf.el ends here
