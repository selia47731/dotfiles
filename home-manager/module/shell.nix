{ pkgs, lib, ... }:

{
  programs = {
    zsh = {
      enable = true;

      enableCompletion = false;

      initContent = ''
        PS1="selia %1~ %# "

        export LSCOLORS="exfxcxdxbxegedabagacad"

        cde() {
          local last_cmd=$(fc -ln -1)
          local -a last_cmd_words=(''${(z)last_cmd})
          local last_arg=''${last_cmd_words[-1]}

          if [[ -d $last_arg ]]; then
            cd -- "$last_arg"
          else
            print -u2 "cde: '$last_arg' is not a directory"
          fi
        }

        source ${pkgs.zinit}/share/zinit/zinit.zsh

        export ZENO_HOME="$HOME/.config/zeno"
        export ZENO_GIT_CAT="bat --color=always"
        export ZENO_GIT_TREE="eza --tree"
        export ZENO_DISABLE_EXECUTE_CACHE_COMMAND=1
        export ZENO_DISABLE_BUILTIN_COMPLETION=1

        # Completion
        zinit wait wait lucid atload"zicompinit; zicdreplay" for \
          zdharma-continuum/null

        #zeno
        zinit ice lucid depth"1" blockf
        zinit light yuki-yano/zeno.zsh

        # Fast Syntax Highlighting
        zinit light zdharma-continuum/fast-syntax-highlighting
        export FAST_SYNTAX_HIGHLIGHTING_THEME="$HOME/.config/zsh/fsh-themes/aardvark-blue.fast-theme"

        # Keybindings
        bindkey ' ' zeno-auto-snippet
        bindkey '^m' zeno-auto-snippet-and-accept-line
        bindkey '^i' zeno-completion
        bindkey '^x ' zeno-insert-space
        bindkey '^x^m' accept-line
        bindkey '^x^z' zeno-toggle-auto-snippet
        bindkey '^r' zeno-history-selection
      ''
      + lib.optionalString pkgs.stdenv.isLinux ''
        export ZENO_DISABLE_SOCK=1
      '';
    };

    fish = {
      enable = true;

      shellAbbrs = {
        vi = "nvim";

        # Git
        st = "git status";
        ga = "git add";
        gc = "git commit";
        gps = "git push";
        gpl = "git pull";

        # eza
        tree = "eza --tree";
        lt = "eza --tree --level=2";
        ll = "eza -l --group-directories-first";
        la = "eza -la --group-directories-first";

        # Date
        date = "LANG=C date '+%a %b %e %T %Z %Y'";
      };

      interactiveShellInit = ''
        set fish_greeting
      '';

      plugins = [
        {
          name = "fzf-fish";
          src = pkgs.fishPlugins.fzf-fish.src;
        }
      ];
    };

    starship = {
      enable = true;
      enableZshIntegration = false;
      enableFishIntegration = true;

      settings = {
        add_newline = true;

        directory = {
          truncation_length = 3;
          truncate_to_repo = true;
          style = "bold cyan";
        };

        git_branch = {
          format = "[$symbol$branch]($style) ";
        };

        git_status = {
          disabled = false;
        };

        cmd_duration = {
          min_time = 500;
          format = "[$duration]($style) ";
        };

        nix_shell = {
          disabled = false;
        };

        character = {
          success_symbol = "[❯](bold green)";
          error_symbol = "[❯](bold red)";
        };
      };
    };

    bat.enable = true;

    eza = {
      enable = true;
      enableZshIntegration = true;
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
    };

    tmux = {
      enable = true;

      prefix = "C-a";
      mouse = true;
      keyMode = "vi";
      historyLimit = 50000;
      terminal = "tmux-256color";

      plugins = with pkgs.tmuxPlugins; [
        sensible
      ];
    };
  };

  home = {
    packages = with pkgs; [
      neovim
      fd
      nkf
      ripgrep
      zinit
      unzip
      wget
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      glpk
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      wl-clipboard
    ];

    sessionPath = [
      "/opt/homebrew/bin"
      "/opt/homebrew/sbin"
      "$HOME/.local/bin"
      "/usr/local/texlive/2026/bin/universal-darwin"
    ];

    sessionVariables = {
      MANPAGER = "nvim +Man!";
      CLICOLOR = "1";
    } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      PUPPETEER_EXECUTABLE_PATH = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
    };
  };
}
