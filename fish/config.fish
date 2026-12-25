function fish_greeting
    # This replaces the greeting with fastfetch using your Noctalia colors
    fastfetch
    echo
    echo
    starship init fish | source
end

# Hermes Agent command
fish_add_path "$HOME/.local/bin"

# OpenClaw (user-local npm global prefix)
fish_add_path "$HOME/.npm-global/bin"

# OpenClaw Completion
test -f '/home/radio/.openclaw/completions/openclaw.fish'; and source '/home/radio/.openclaw/completions/openclaw.fish'

# Zathura workaround: zathura-pdf-mupdf from the current CachyOS repo links
# libcmark-gfm.so.0.29.0.gfm.13, but cmark-gfm now ships .gfm.14. The PDF plugin
# then fails to load, leaving zathura with no backend and every PDF a black
# window. ~/.local/bin/zathura points the old soname at the current library.
# ~/.local/bin lands *after* /usr/sbin via fish_add_path above, so alias it.
# Remove this block (and the shim) once a rebuilt zathura-pdf-mupdf arrives.
if test -x $HOME/.local/bin/zathura
    alias zathura=$HOME/.local/bin/zathura
end
