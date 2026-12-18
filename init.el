;;; -*- lexical-binding: t; -*-
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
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
(setq scroll-conservatively most-positive-fixnum)
(setq auto-save-default nil)
(setq completion-styles '(flex basic))

; doc-view-mode
(setq doc-view-continuous t)
(setq doc-view-pdfdraw-program "mutool")

; slime
(setq inferior-lisp-program "sbcl")
(require 'slime-autoloads)
(slime-setup '(slime-fancy))
