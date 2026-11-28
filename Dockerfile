
FROM codercom/code-server:latest

USER root

RUN apt-get update && apt-get install -y \
    git curl wget nano vim \
    python3 python3-pip python3-venv \
    nodejs npm unzip zip \
    build-essential \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create workspace
RUN mkdir -p /home/coder/project \
    && chown -R coder:coder /home/coder/project

# LapioPlays terminal branding
RUN cat >> /home/coder/.bashrc <<'EOF'

# =====================================
#       LAPIOPLAYS TERMINAL
# =====================================

export PS1='\[\e[1;36m\]LapioPlays\[\e[0m\] \[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\] \$ '

__lapioplays_command_complete() {
    local status=$?
    printf '\n\033[1;35m[LapioPlays]\033[0m Command completed (exit: %s)\n' "$status"
}

PROMPT_COMMAND=__lapioplays_command_complete

clear
printf '\033[1;36m'
echo '  _                    ____  _             '
echo ' | |    __ _ _ __  (_)  |  _ \| | __ _ _   _ ___'
echo ' | |   / _` |  | | | | | |_) | |/ _` | | | / __|'
echo ' | |__| (_| | |_) | | |  __/| | (_| | |_| \__ \'
echo ' |_____\__,_| .__/|_|_|_|   |_|\__,_|\__, |___/'
echo '             |_|                     |___/'
printf '\033[0m'
echo '       Welcome to LapioPlays VS Code!'
echo '       Your workspace is ready.'
echo '--------------------------------------------'
EOF

RUN chown coder:coder /home/coder/.bashrc

USER coder

EXPOSE 10000

CMD ["sh", "-c", "exec code-server --bind-addr 0.0.0.0:${PORT:-10000} --auth password /home/coder/project"]
