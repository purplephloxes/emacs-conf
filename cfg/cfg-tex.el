;;; cfg/cfg-tex.el --- LaTeX -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; LaTeX, I use it a lot. Very extensive user of it I am.
;; Also refer to cfg-pdf.el since I do a split setup
;; You know, one side is the .tex and the other is the .pdf
;;
;; Anyway, this is a very messy piece piece of **** that really needs to better
;; Eventually I'll steal someone else's code for this.

;;; "code":

(require 'reftex)
(use-package auctex)

;; indentation
(setq LaTeX-indent-level 3)
(setq TeX-brace-indent-level 3)

;; config
(setq TeX-auto-save t)
(setq TeX-parse-self t)
(setq-default TeX-master nil)

;; flymake & electric
(setq TeX-electric-math '("$" . "$"))
(add-hook 'LaTeX-mode-hook #'flymake-mode)

;; synctex :(
(setq TeX-source-correlate-method 'synctex)
(setq TeX-source-correlate-start-server t)
(add-hook 'TeX-mode-hook #'TeX-source-correlate-mode)
(setq TeX-PDF-mode t)

;; compilation (oh no)
(setq TeX-view-program-selection
      '((output-pdf "PDF Tools")))
(add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer) ;; auto-ref

;; RefTex
(add-hook 'LaTeX-mode-hook 'turn-on-reftex) ;; w/ AUCTeX LaTeX mode
(add-hook 'latex-mode-hook 'turn-on-reftex) ;; w/ Emacs latex mode
(setq reftex-plug-into-AUCTeX t)
(setq reftex-enable-partial-scans t)
(setq reftex-save-parse-info t)
(setq reftex-use-multiple-selection-buffers t)

;;; code:

;; stop focus theft
(setq pdf-sync-forward-display-action ;; shoutout to u//karthink on r/emacs
      '((display-buffer-reuse-window) ;; post title was "Restore focused window after compiling LaTeX document"
        (inhibit-same-window . t) ;; OP was u/Abnormal_Form
        (inhibit-select-window . t)))

;; stop fwd search on c-c c-a
(with-eval-after-load 'tex
  (define-advice TeX-command-sequence (:around (orig-fun command &optional reset file-fn) skip-final-view)
    "Run a compile-all sequence as usual, but stop instead of running
the final \"View\" step — the already-visible PDF buffer gets updated
anyway via `TeX-after-compilation-finished-functions'."
    (if (and (eq command t)
             (equal (TeX-command-default (or file-fn #'TeX-master-file))
                    TeX-command-Show))
        (message "Compilation finished.")
      (funcall orig-fun command reset file-fn))))

;; user macros in math completion
(with-eval-after-load 'latex
  (define-advice TeX--complete-find-entry (:filter-return (entry) math-user-macros)
    "Complete user-defined macros in math mode too."
    (if (eq (car entry) 'LaTeX--after-math-macro-prefix-p)
        (list (car entry) 1
              (lambda ()
                (append (TeX-symbol-list-filtered)
                        (seq-filter #'stringp
                                    (append (mapcar #'cadr LaTeX-math-list)
                                            (mapcar #'cadr LaTeX-math-default)))))
              (nth 3 entry))
      entry)))

(provide 'cfg-tex)
;;; cfg-tex.el ends here
