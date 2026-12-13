if status is-interactive
    # Commands to run in interactive sessions can go here
end

# 1password
set -x OP_BIOMETRIC_UNLOCK_ENABLED true

set -x ITERM_ENABLE_SHELL_INTEGRATION_WITH_TMUX YES
# Created by `pipx` on 2024-09-04 14:58:19
set PATH $PATH $HOME/.local/bin

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "$HOME/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# MOAR for cat
set --export MOAR '--statusbar=bold --no-linenumbers --quit-if-one-screen --no-statusbar'
# abbr --add cat "bat -pp"

set --export TERM "xterm-256color"

# Added by LM Studio CLI (lms)
set -gx PATH $PATH $HOME/.lmstudio/bin
# End of LM Studio CLI section
