{ ... }:
{
  programs.nixvim = {
    enable = true;

    globals.mapleader = "";

    clipboard.providers.wl-copy.enable = true;

    editorconfig.enable = true;

    opts = {
      number = true;
      relativenumber = true;
      clipboard = "unnamedplus";

      expandtab = true;
      shiftwidth = 2;
    };

    keymaps = [
      # --- which-key ---
      {
        mode = "n";
        key = "<leader><leader>";
        action = "<cmd>WhichKey<cr>";

      }
      # --- File Navigation (Neo-tree) ---
      {
        mode = "n";
        key = "e";
        action = "<cmd>Neotree toggle<cr>";
      }
      # --- Telescope ---
      {
        mode = "n";
        key = "<leader>ff";
        action = "<cmd>Telescope find_files<cr>";
      }
      {
        mode = "n";
        key = "<leader>sg";
        action = "<cmd>Telescope live_grep<cr>";
      }
      # --- Bufferline ---
      # Shift+H и Shift+L для быстрого перелистывания файлов
      {
        mode = "n";
        key = "<S-h>";
        action = "<cmd>bprevious<cr>";
      }
      {
        mode = "n";
        key = "<S-l>";
        action = "<cmd>bnext<cr>";
      }
    ];

    colorschemes.kanagawa.enable = true;

    plugins = {
      lualine.enable = true;
      bufferline.enable = true;
      treesitter.enable = true;
      telescope.enable = true;
      neo-tree.enable = true;
      which-key.enable = true;
<<<<<<< Updated upstream
      lsp-format.enable = true;
=======
      editorconfig.enable = true;
      lsp-format.enabe = true;
>>>>>>> Stashed changes
    # found a widely used formatting plugin, for future use
    # conform = {
    #   enable = true;
    #   formatOnSave = {
    #     lspFallback = true;
    #     timeoutMs = 500;
    #   };
    #   formattersByFt = {
    #     nix = [ "nixfmt" ];
    #     c = [ "clang-format" ];
    #     haskell = [ "ormolu" ];
    #   };
    # };

      dashboard = {
        enable = true;
        settings = {
          theme = "doom";
          config = {
            header = [
              "                                 "
              "  ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖       "
              "  ▜███▙       ▜███▙  ▟███▛       "
              "   ▜███▙       ▜███▙▟███▛        "
              "    ▜███▙       ▜██████▛         "
              "     ▜███▙       ▜████▛          "
              "      ▜███▙       ▜██▛           "
              "       ▜███▙       ▜▛            "
              "        ▜███▙      ▟█            "
              "         ▜███▙    ▟███           "
              "                                 "
              "          N I X V I M            "
            ];
            center = [
              { action = "Telescope find_files"; desc = " Find file"; icon = " "; key = "f"; }
              { action = "Telescope live_grep";  desc = " Find text"; icon = " "; key = "g"; }
              { action = "qa";                   desc = " Quit";      icon = " "; key = "q"; }
            ];
          };
        };
      };

      blink-cmp = {
        enable = true;
        settings = {
          keymap = {
            preset = "super-tab";
          };
        };
      };

      notify.enable = true;
      noice = {
        enable = true;
        settings = {
          presets = {
            bottom_search = true;
            command_palette = true;
          };
        };
      };

      lsp = {
        enable = true;
        servers = {
          clangd.enable = true;
          nixd.enable  = true;
          hls = {
            enable = true;
            installGhc = false;
          };
        };
      };
    };
  };
}
