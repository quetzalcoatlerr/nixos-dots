{ pkgs, ... }:
{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
    extraPackages = epkgs: [
      # devshells + lsp completion
      epkgs.corfu
      epkgs.envrc

      # minibuffer completion + search
      epkgs.vertico
      epkgs.orderless
      epkgs.consult

      # git + term
      epkgs.magit
      epkgs.vterm

      # langs
      epkgs.nix-ts-mode
      epkgs.haskell-mode
      epkgs.clojure-mode
      epkgs.cider
      epkgs.treesit-grammars.with-all-grammars
    ];
  };

  services.emacs = {
    enable = true;
    defaultEditor = false;  
  };

  xdg.configFile."emacs/init.el".source = ./init.el;
}
