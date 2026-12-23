;;; init.el --- init.el (no duh :D) -*- lexical-binding: t; -*-

;;; author: purplephloxes
;;
;; no claim on code or packages, just that these are my configs
;; and this statement is applicable to all the other files here
;; shoutout to the people who write emacs (packages), it's fire

;;; commentary:
;;
;; my better init.el!
;; declared bankruptcy on the old circa 2026/12/18
;; monofiles --> blehhh :(
;; modular ----> yippee!!!

;;; a note on style:
;;
;; big fan of using what's already there
;; if there's a config option for it, use that
;; don't write messy elisp for nothing !!!!

;;; code:

;; package management
(eval-and-compile
  (require 'package)
  (require 'use-package)
  (package-initialize))

(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
	     ("nongnu" . "https://elpa.nongnu.org/nongnu/")
	     ("melpa" . "https://melpa.org/packages/")))
(unless package-archive-contents
  (package-refresh-contents))
(setq use-package-always-ensure t) ;; will download not-installed packages!

;; indents (yes its that important)
(setq-default tab-width 3)
(setq-default indent-tabs-mode nil) ;; langs may override (Go, Makefiles, etc.)

;; ~/.emacs.d/cfg requireable & trusted
(eval-and-compile
  (add-to-list 'load-path (expand-file-name "cfg" user-emacs-directory)))
(setopt trusted-content '("~/.emacs.d/cfg/"))

;;; requires:

(require 'cfg-qol)
(require 'cfg-magit)
(require 'cfg-corfu)
(require 'cfg-elisp)

;; documents
(require 'cfg-pdf)
(require 'cfg-tex) ;; this one is bad
(require 'cfg-org) ;; life in plaintext!

;; programming~!
(require 'cfg-eglot)
(require 'cfg-cc) ;; auto ellemtel
(require 'cfg-cl)
(require 'cfg-go) ;; for psws
(require 'cfg-ps1) ;; shellpower
(require 'cfg-f90)
(require 'cfg-sicp) ;; wizard book :)
(require 'cfg-langs) ;; misc

;;; init.el ends here
