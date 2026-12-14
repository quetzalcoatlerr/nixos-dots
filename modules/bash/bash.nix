{ ... }:
{
  programs.bash = {
    enable = true;
    enableCompletion = true;

    initExtra = ''
      source ~/.dotfiles/modules/bash/.bashrc
    '';
  };
}
