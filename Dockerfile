
FROM codercom/code-server:latest

USER root

RUN apt-get update && apt-get install -y \
    git curl wget nano vim \
    python3 python3-pip python3-venv \
    nodejs npm unzip zip build-essential \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /home/coder/project \
    /home/coder/.config/code-server \
    && chown -R coder:coder /home/coder

RUN cat >> /home/coder/.bashrc <<'EOF'

export PS1='\[\e[1;36m\]LapioPlays\[\e[0m\] \u@\h:\w \$ '

__lapioplays_complete() {
    local status=$?
    echo -e "\n\033[1;35m[LapioPlays]\033[0m Command completed (exit: $status)"
}

PROMPT_COMMAND=__lapioplays_complete

clear
echo -e "\033[1;36m"
echo "===================================="
echo "       LAPIOPLAYS VS CODE"
echo "===================================="
echo -e "\033[0m"
echo "Welcome to your development workspace!"
echo "Code Anywhere. Build Anything."
echo "------------------------------------"
EOF

RUN chown coder:coder /home/coder/.bashrc

USER coder

EXPOSE 10000

# Bypass the original code-server entrypoint
ENTRYPOINT ["/bin/sh", "-c"]

CMD ["test -n \"$PASSWORD\" || { echo 'ERROR: PASSWORD is required'; exit 1; }; mkdir -p /home/coder/.config/code-server && umask 077 && printf 'bind-addr: 0.0.0.0:%s\\nauth: password\\npassword: %s\\ncert: false\\n' \"${PORT:-10000}\" \"$PASSWORD\" > /home/coder/.config/code-server/config.yaml && exec code-server --config /home/coder/.config/code-server/config.yaml /home/coder/project"]
