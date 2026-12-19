;;; cfg/cfg-qol.el --- quality of life! -*- lexical-binding: t; -*-

;;; author: purplephloxes

;;; commentary:
;;
;; probably closer to misc than anything else
;; but these do make my life easier!

;;; code:

;;; setting the backup directory
;;
;; should reduce the clutter of the backup files
;; i.e the # and ~ files
(setq backup-directory-alist `(("." . ,(concat user-emacs-directory "backups"))))

;;; custom.el clutter
;;
;; M-x customize and all like to put clutter in init.el
;; This just throws it into ~/.emacs.d/custom.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file)) ;; Still got stuff in it

;;; newlines at the end of files
;;
;; It's the law!
(setq require-final-newline t)

;;; make the -*- stuff look different
;;
;; that's why it (should) be grey/blue at the top
;; after all, it's special
(font-lock-add-keywords
 'emacs-lisp-mode
 '(("\\(-\\*-.*-\\*-\\)" 1 'font-lock-preprocessor-face prepend)))

(provide 'cfg-qol)
;;; cfg-qol.el ends here
