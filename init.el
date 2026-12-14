;; requires
(require 'package)
(require 'use-package)
(require 'reftex) ;; latex

;; package management
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
	     ("nongnu" . "https://elpa.nongnu.org/nongnu/")
	     ("melpa" . "https://melpa.org/packages/")))
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))
(setq use-package-always-ensure t)

;; basics
(use-package magit)
(use-package pdf-tools) ;; pdf viewing
(use-package corfu) ;; typing suggestions

;; lang modes
(use-package go-mode) ;; for psws
(use-package slime) ;; for lisping
(use-package powershell) ;; shellpower
(use-package auctex) ;; latex
(use-package fennel-mode) ;; Fennel

;; preferences
(setq-default tab-width 3)
(setq-default indent-tabs-mode nil)

;; eglot
(with-eval-after-load 'eglot
  (setopt eglot-send-changes-idle-time 0))

;; corfu config
(setq corfu-auto t)
(setq corfu-auto-delay 0.1)
(setq corfu-auto-prefix 1)
(setq eglot-ignored-server-capabilities
      '(:documentOnTypeFormattingProvider))
(global-corfu-mode 1)

;; cc setup
(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)
(setq c-default-style '((other . "ellemtel"))) ;; auto ellemtel

;; go setup
(add-hook 'go-mode-hook #'eglot-ensure)
(add-hook 'go-mode-hook (lambda () (setq indent-tabs-mode t)))

;; lisp & slime
;;; slime setup
(slime-setup '(slime-fancy slime-quicklisp slime-asdf slime-mrepl))
(setq inferior-lisp-program "sbcl")
;;; convenience for lisp-mode
(add-to-list 'auto-mode-alist '("\\.cl\\'" . lisp-mode))
(defun my/slime-auto-start ()
  (unless (slime-connected-p)
    (save-selected-window
      (slime))))
(add-hook 'slime-mode-hook #'my/slime-auto-start)

;; powershell setup
(setq powershell-indent 3
      powershell-continuation-indent 3)

;; Fennel setup
(add-hook 'fennel-mode-hook 'eglot-ensure)

;; pdf-tools setup
(pdf-loader-install)

;; Makefile setup
(add-hook 'makefile-mode-hook (lambda () (setq indent-tabs-mode t)))

;; FORTRAN setup
(add-hook 'f90-mode-hook #'eglot-ensure)

;; latex setup
;;; AUCTeX
;;;; indentation
(setq LaTeX-indent-level 3)
(setq TeX-brace-indent-level 3)
;;;; config
(setq TeX-auto-save t)
(setq TeX-parse-self t)
(setq-default TeX-master nil)
;;;; checking & typing
(setq TeX-electric-math '("$" . "$"))
(add-hook 'LaTeX-mode-hook #'flymake-mode)
;;;; synctex
(setq TeX-source-correlate-method 'synctex)
(setq TeX-source-correlate-start-server t)
(add-hook 'TeX-mode-hook #'TeX-source-correlate-mode)
(setq TeX-PDF-mode t)
;;;; compilation
(setq TeX-view-program-selection
      '((output-pdf "PDF Tools")))
(add-hook 'pdf-view-mode-hook #'pdf-view-roll-minor-mode)
(add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer) ;; auto-ref
;;; RefTex
(add-hook 'LaTeX-mode-hook 'turn-on-reftex) ;; w/ AUCTeX LaTeX mode
(add-hook 'latex-mode-hook 'turn-on-reftex) ;; w/ Emacs latex mode
(setq reftex-plug-into-AUCTeX t)
(setq reftex-enable-partial-scans t)
(setq reftex-save-parse-info t)
(setq reftex-use-multiple-selection-buffers t)
;;; custom stuff to make it not suck
;;;; no stolen focus
(setq pdf-sync-forward-display-action ;; shoutout to u//karthink on r/emacs
      '((display-buffer-reuse-window) ;; post title was "Restore focused window after compiling LaTeX document"
        (inhibit-same-window . t) ;; OP was u/Abnormal_Form
        (inhibit-select-window . t)))
;;;; stop fwd search on c-c c-a recompilation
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
;;;; user macros in math completion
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
