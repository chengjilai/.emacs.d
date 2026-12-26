;;; -*- lexical-binding: t; -*-
(setq resize-mini-windows t)
(setq mouse-1-click-follows-link nil)
(global-set-key [down-mouse-1] #'ignore)
(global-set-key [mouse-1] #'ignore)
(global-set-key [mouse-2] #'ignore)
(menu-bar-mode -1)
(setq-default mode-line-format nil)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)
(setq inhibit-startup-echo-area-message (user-login-name))
(set-fringe-mode 0)
(load-theme 'modus-vivendi t)
(set-face-attribute 'default nil :font "Noto Sans Mono CJK SC" :height 180)
(set-face-attribute 'line-number nil :background "#000000")
(blink-cursor-mode -1)
(global-hl-line-mode t)
(global-visual-line-mode 1)
(setq window-divider-default-places t
      window-divider-default-right-width 1
      window-divider-default-bottom-width 1)
(set-face-foreground 'window-divider "#ffffff")
(window-divider-mode 1)
(fido-vertical-mode 1)
(global-completion-preview-mode 1)
(setopt completion-eager-display t)
(setopt completion-eager-update t)
(setopt completions-sort 'historical)
(setq completions-format "one-column")
(setq minibuffer-visible-completions t)
(setopt eldoc-help-at-pt t)
(electric-pair-mode 1)
(electric-indent-mode 1)
(which-key-mode 1)
(setq which-key-idle-delay 0)
(setq scroll-conservatively most-positive-fixnum)
(setq auto-save-default nil)
(setq completion-styles '(flex basic))
(setopt gdb-many-windows t)
(setq elisp-fontify-semantically t)

(global-display-line-numbers-mode 1)
(define-advice display-line-numbers--turn-on (:around (orig) skip-special-modes)
  (unless (derived-mode-p 'xwidget-webkit-mode 'doc-view-mode)
    (funcall orig)))

;; xwidget-webkit-mode
(define-advice xwidget-webkit-scroll-up-line (:around (orig &optional n) bigger)
  (funcall orig (* (or n 1) 3)))
(define-advice xwidget-webkit-scroll-down-line (:around (orig &optional n) bigger)
  (funcall orig (* (or n 1) 3)))

;; doc-view-mode
(setq doc-view-continuous t)
(setq doc-view-pdfdraw-program "mutool")

;; slime
(setq inferior-lisp-program "sbcl")

;; racket

;; gnus
(setq user-full-name "成继来")
(setq user-mail-address "chengjilai@sjtu.edu.cn")
(setq gnus-select-method
      '(nnimap "sjtu"
               (nnimap-address "mail.sjtu.edu.cn")
               (nnimap-server-port 993)
               (nnimap-stream ssl)))
(setq message-send-mail-function 'smtpmail-send-it
      smtpmail-smtp-server "mail.sjtu.edu.cn"
      smtpmail-smtp-service 465
      smtpmail-stream-type 'ssl
      smtpmail-smtp-user "chengjilai@sjtu.edu.cn")
(setq gnus-fetch-old-headers t)


;; dired
(setq dired-listing-switches "-alh")
(with-eval-after-load 'dired
  (setq dired-x-hands-off-my-keys nil)
  (require 'dired-x)
  )

;; magit
(with-eval-after-load 'magit
  (require 'forge))

;; flake
(require 'project)
(add-to-list 'project-vc-extra-root-markers "flake.nix")
(defvar flake-environment-cache (make-hash-table :test #'equal))
(defun flake-environment (project)
  (or (gethash project flake-environment-cache)
      (puthash
       project
       (with-temp-buffer
	 (let ((default-directory (project-root project)))
	   (when (zerop (call-process "nix" nil t nil "develop" "-c" "env" "-0"))
	     (split-string (buffer-string) "\0" t))))
       flake-environment-cache)))

;; mikan
(customize-set-variable 'agda2-program-name "mikan")

(defun activate-flake-environment ()
  (when-let* ((project (project-current)))
    (setq-local process-environment
                (copy-sequence (flake-environment project)))
    (setq-local exec-path
                (append (parse-colon-path (getenv "PATH"))
                        (list exec-directory)))
    (when-let* ((mikan (executable-find "mikan")))
      (let ((file (with-temp-buffer (call-process mikan nil t nil "--emacs-mode" "locate") (buffer-string))))
	(add-to-list 'load-path (file-name-directory file))
	(require 'agda2)))
    (when (derived-mode-p 'eshell-mode)
      (eshell-set-path (getenv "PATH")))))

(defun activate-flake-before-auto-mode ()
  (when (and buffer-file-name
             (string-match-p "\\.\\(?:agda\\|lagda\\)\\'"
                             buffer-file-name))
    (when-let* ((project (project-current)))
      (let* ((process-environment (flake-environment project))
             (exec-path (append (parse-colon-path (getenv "PATH"))
                                (list exec-directory)))
             (mikan (executable-find "mikan")))
        (let ((file (with-temp-buffer
                      (call-process mikan nil t nil "--emacs-mode" "locate")
                      (buffer-string))))
          (add-to-list 'load-path (file-name-directory file))
          (require 'agda2)
          (add-hook 'agda2-mode-hook #'activate-flake-environment))))))


(advice-add 'set-auto-mode :before
            #'activate-flake-before-auto-mode)


(add-hook 'find-file-hook #'activate-flake-environment)
(add-hook 'eshell-mode-hook #'activate-flake-environment)
(add-hook 'comint-mode-hook #'activate-flake-environment)
