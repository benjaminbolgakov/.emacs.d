;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;
; Theme Packages ;
;;;;;;;;;;;;;;;;;;

(use-package exotica-theme
  :ensure t
  :defer t)

(use-package doom-themes
  :ensure t
  :defer t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  ;; (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  ;; (doom-themes-neotree-config)
  ;; or for treemacs users
  ;; (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(use-package catppuccin-theme
  :ensure t
  :defer t
  :custom
  ;; Must be set before loading catppuccin
  (catppuccin-flavor 'mocha))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Default & Runtime Switching ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defvar my/default-theme 'molokai
  "Default theme loaded at Emacs startup.")

(defun my/load-theme (theme)
  "Disable all currently enabled themes and load THEME without confirmation."
  (interactive
   (list (intern (completing-read "Load custom theme: "
                                  (mapcar #'symbol-name (custom-available-themes))
                                  nil t))))
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme theme t))

;; Load default theme at startup
(my/load-theme my/default-theme)

;;;;;;;;;;;
; Loading ;
;;;;;;;;;;;
(validate-font def-sys-font)
(set-face-attribute 'default nil
                    :family def-sys-font
                    :height 102
                    :weight 'normal
                    :width 'normal)

;; Provides utilities for displaying elements of the mode-line as tabs and ribbons.
;; (use-package moody
;;   :ensure t
;;   :config
;;   (setq x-underline-at-descent-line t)
;;   (moody-replace-mode-line-buffer-identification)
;;   (moody-replace-vc-mode))

;; Implements a nested menu giving access to all minor modes.
(use-package minions
  :ensure t
  :config
  (minions-mode 1))

;; Template for displaying title-bar of visible frames.
(setq frame-title-format `("%b@emacs" ,(number-to-string emacs-major-version)))

(provide 'theme-init)
