;;; cfg/cfg-org.el --- org mode! -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; just need basics:
;; that being, my stuff not being cooked
;;
;; I gotta say, this was somehow rage inducing
;; prolly a skill issue on my part though


;;; code:

(use-package org)
(use-package org-fragtog) ;; toggles tex previews

;; rendering latex

(plist-put org-format-latex-options :scale 1.5)
(when (executable-find "dvisvgm")
  (setq org-preview-latex-default-process 'dvisvgm))
(setq org-startup-with-latex-preview t)
(add-hook 'org-mode-hook #'org-fragtog-mode)


;; src blocks & babel

(setq org-src-window-setup 'current-window
      org-src-preserve-indentation t)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t) (scheme . t)))

;; tangling & detangling

(add-hook 'org-mode-hook
          (lambda ()
            (add-hook 'after-save-hook #'org-babel-tangle nil t)))

(setf (alist-get :comments org-babel-default-header-args) "link")

(provide 'cfg-org)
;;; cfg-org.el ends here
