;;; minimal emacs conf -*- lexical-binding: t; -*-

;; UI + defaults
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq inhibit-startup-screen t
      make-backup-files nil
      auto-save-default nil
      ring-bell-function 'ignore)

(global-display-line-numbers-mode 1)
(global-auto-revert-mode 1)
(electric-pair-mode 1)
(savehist-mode 1)
(recentf-mode 1)

;; which-key
(setq which-key-idle-delay 0.4)
(which-key-mode 1)

;; minibuff completion + search
(vertico-mode 1)
(setq completion-styles '(orderless basic)
      completion-category-overrides '((file (styles basic partial-completion))))

(global-set-key (kbd "C-x b") #'consult-buffer)
(global-set-key (kbd "M-s r") #'consult-ripgrep)
(global-set-key (kbd "M-s l") #'consult-line)

;; completion popup
(setq corfu-auto t
      corfu-auto-delay 0.2
      corfu-auto-prefix 2)
(global-corfu-mode 1)

;; git + term
(global-set-key (kbd "C-x g") #'magit-status)
(global-set-key (kbd "C-c t") #'vterm)

;; file extension -> major mode associations + tree-sitter remaps
(dolist (mapping '(("\\.nix\\'" . nix-ts-mode)
                   ("flake\\.lock\\'" . js-json-mode)
                   ("\\.hs\\'" . haskell-mode)
                   ("\\.lhs\\'" . literate-haskell-mode)
                   ("\\.cabal\\'" . haskell-cabal-mode)
                   ("\\.clj\\'" . clojure-mode)
                   ("\\.cljs\\'" . clojurescript-mode)
                   ("\\.cljc\\'" . clojurec-mode)
                   ("\\.edn\\'" . clojure-mode)
                   ("\\(?:CMakeLists\\.txt\\|\\.cmake\\)\\'" . cmake-ts-mode)))
  (add-to-list 'auto-mode-alist mapping))

(setq major-mode-remap-alist
      '((c-mode . c-ts-mode)
        (c++-mode . c++-ts-mode)
        (c-or-c++-mode . c-or-c++-ts-mode)))

;; lsp (built-in Eglot)
(dolist (hook '(nix-ts-mode-hook
                haskell-mode-hook
                c-ts-mode-hook
                c++-ts-mode-hook))
  (add-hook hook #'eglot-ensure))

;; nix devshell integration (MUST stay last so its hooks run first)
(envrc-global-mode 1)
