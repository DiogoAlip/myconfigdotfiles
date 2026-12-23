# All User Configs goes here

# =============================================================================
# ALIASES (Funcionan igual en Fish, solo quitamos las comillas innecesarias)
# =============================================================================

# zoxide aliases
alias ze='zoxide edit'

# eza aliases
alias es='eza --color=always --group-directories-first --long --icons'
alias el='eza -la --icons --octal-permissions --group-directories-first'
alias e='eza -bGF --header --git --color=always --group-directories-first --icons'
alias elm='eza -lbGd --header --git --sort=modified --color=always --group-directories-first --icons'
alias ea='eza --long --all --group --group-directories-first'
alias ex='eza -lbhHigUmuSa@ --time-style=long-iso --git --color-scale --color=always --group-directories-first --icons'
alias eS='eza -1 --color=always --group-directories-first --icons'
alias et='eza --tree --level=3 --color=always --group-directories-first --icons'
alias e.="eza -a | grep -E '^\.'"

# =============================================================================
# VARIABLES DE ENTORNO Y PATH (Sintaxis nativa de Fish)
# =============================================================================

# Path del sistema base
fish_add_path /usr/local/bin /usr/bin /bin /usr/sbin /sbin

# Bun
set -gx BUN_INSTALL "$HOME/.bun"
fish_add_path "$BUN_INSTALL/bin"

# PNPM
set -gx PNPM_HOME "/Users/diogo/.local/share/pnpm"
if not contains "$PNPM_HOME" $PATH
    fish_add_path "$PNPM_HOME"
end

# Zoxide
fish_add_path "$HOME/.local/bin"

# GO
fish_add_path (go env GOPATH)/bin

# =============================================================================
# INICIALIZACIÓN DE HERRAMIENTAS (Zoxide, Atuin, FZF)
# =============================================================================

# Inicializar Zoxide para Fish
zoxide init fish | source

# Inicializar Atuin para Fish
atuin init fish | source

# Inicializar FZF para Fish
fzf --fish | source

# =============================================================================
# NOTA SOBRE NVM (Node Version Manager)
# =============================================================================
# El script original de NVM ('nvm.sh') es Bash puro y romperá Fish si intentas cargarlo.
# Para usar NVM en Fish de forma nativa, ejecuta este comando una sola vez en tu terminal:
#
# fisher install jorgebucaran/nvm.fish
#
# (Requiere tener instalado 'fisher', el gestor de plugins de Fish).

# Inicializar el prompt de Starship
starship init fish | source
fnm env --use-on-cd | source

# Added by Antigravity CLI installer
set -gx PATH "/Users/diogo/.local/bin/" $PATH

# pnpm
set -gx PNPM_HOME '/Users/diogo/.local/share/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end


# Added by Antigravity CLI installer
set -gx PATH "/Users/diogo/.local/bin" $PATH
