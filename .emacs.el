;; prevent emacs from writing shit here (
(setq custom-file "~/.emacs-custom-file.el")
;; )

(add-to-list 'initial-frame-alist '(fullscreen . maximized))
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 1)
(global-display-line-numbers-mode 1)
(ido-mode 1)
(ido-everywhere 1)
(line-number-mode 1)
(column-number-mode 1)
(size-indication-mode 1)
(electric-pair-mode 1)
(setq split-height-threshold 0)
(setq split-width-threshold nil)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

(setq select-enable-clipboard t)
(setq select-enable-primary nil)
(setq select-active-regions nil)

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;(load-file custom-file)
(load custom-file 'noerror)

(add-to-list 'load-path "~/.emacs.local/")

(require 'smex)
(smex-initialize)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(require 'simpc-mode)
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

(require 'move-text)
(global-set-key (kbd "M-<up>") 'move-text-up)
(global-set-key (kbd "M-<down>") 'move-text-down)

(require 'odin-mode)

(require 'jai-mode)

(add-to-list 'load-path "~/.emacs.local/multiple-cursors/")

(require 'multiple-cursors)

(global-set-key (kbd "C-M-<up>")   'mc/mark-previous-lines)
(global-set-key (kbd "C-M-<down>") 'mc/mark-next-lines)
(global-set-key (kbd "M-<mouse-1>") 'mc/add-cursor-on-click)
(global-set-key (kbd "C-S-l") 'mc/mark-all-like-this)

(defun mc/vscode-ctrl-d ()
  "Select word/symbol under cursor on first press, then mark next like this."
  (interactive)
  (if (use-region-p)
      (mc/mark-next-like-this 1)
    (let ((bounds (bounds-of-thing-at-point 'symbol)))
      (when bounds
        (goto-char (car bounds))
        (set-mark (cdr bounds))
        (activate-mark)))))

(global-set-key (kbd "C-d") 'mc/vscode-ctrl-d)

(define-key mc/keymap (kbd "<escape>") 'mc/keyboard-quit)

;; only add cursors relative to the canonical cursor
(setq mc/cmds-to-run-once
      '(mc/mark-next-lines
        mc/mark-previous-lines
        mc/vscode-ctrl-d))

;; custom functions (
;; agm-duplicate-line (

;; duplicate-line version that moves the cursor to the
;;   correct position on the new line.
(defun agm-duplicate-line ()
  "Duplicate current line"
  (interactive)
  (let ((column (- (point) (point-at-bol)))
	(line (let ((s (thing-at-point 'line t)))
		(if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))
(global-set-key (kbd "C-,") 'agm-duplicate-line)
;; ) // agm-duplicate-line

;; ) // custom functions

;; theme and font (
(add-to-list 'custom-theme-load-path "~/.emacs.local/themes/")

;;(load-theme 'vscode-dark-plus t)

(load-theme 'gruber-darker t)

(set-face-attribute 'default nil
                    :family "Iosevka"
                    :height 120
                    :weight 'regular)
;; )

(setq initial-buffer-choice "~/")
