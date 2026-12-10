;;; -*- lexical-binding: t; -*-
(add-hook 'post-command-hook (lambda () (setq cursor-type 'box)))
; this line changes the cursor from a line to a box in insert state of viper mode
; no idea why simple (setq cursor-type 'box) does not work
(setq auto-save-default nil)
(setq completion-styles '(flex basic))
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq scroll-conservatively most-positive-fixnum)

(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)
(setq inhibit-startup-echo-area-message (user-login-name))
(set-fringe-mode 0)
(load-theme 'modus-vivendi t)
(global-display-line-numbers-mode 1)
(set-face-attribute 'line-number nil :background "#000000")
(blink-cursor-mode -1)
(global-hl-line-mode t)
(global-visual-line-mode 1)
(which-key-mode 1)
(setq viper-mode t)
(require 'viper)
(define-key viper-vi-global-user-map (kbd "SPC") 'execute-extended-command)
(define-key viper-vi-global-user-map (kbd "+") 'global-text-scale-adjust)
(define-key viper-vi-global-user-map (kbd "-") 'global-text-scale-adjust)
(define-key viper-vi-global-user-map (kbd "v") 'set-mark-command)
(define-key viper-vi-global-user-map (kbd "L") 'other-window)
(define-key viper-vi-global-user-map (kbd "H") 'other-window-backward)
(define-key viper-vi-global-user-map (kbd "J") 'previous-buffer)
(define-key viper-vi-global-user-map (kbd "K") 'next-buffer)

(setq viper-insert-state-cursor-color "#ffaa00")

; dired
(add-to-list 'viper-vi-state-mode-list 'dired-mode)
(setq viper-emacs-state-mode-list (delq 'dired-mode viper-emacs-state-mode-list))

; eww-mode
(add-to-list 'viper-vi-state-mode-list 'eww-mode)
(setq viper-emacs-state-mode-list (delq 'eww-mode viper-emacs-state-mode-list))

; messages-buffer-mode
(add-to-list 'viper-vi-state-mode-list 'messages-buffer-mode)
(setq viper-emacs-state-mode-list (delq 'messages-buffer-mode viper-emacs-state-mode-list))

; help-mode
(add-to-list 'viper-vi-state-mode-list 'help-mode)
(setq viper-emacs-state-mode-list (delq 'help-mode viper-emacs-state-mode-list))

; doc-view-mode
(add-to-list 'viper-vi-state-mode-list 'doc-view-mode)
(setq viper-emacs-state-mode-list (delq 'doc-view-mode viper-emacs-state-mode-list))
(add-hook 'doc-view-mode-hook
          (lambda ()
            (viper-add-local-keys
             'vi-state
             '(("j" . doc-view-next-line-or-next-page)
               ("k" . doc-view-previous-line-or-previous-page)
               ("+" . doc-view-enlarge)
               ("-" . doc-view-shrink)
               ("G" . (lambda (arg) (interactive "P") (if arg (doc-view-goto-page (prefix-numeric-value arg)) (doc-view-last-page))))))))
(setq doc-view-continuous t)
(setq doc-view-pdfdraw-program "mutool")

; slime
(setq inferior-lisp-program "sbcl")
(require 'slime-autoloads)
(slime-setup '(slime-fancy))

