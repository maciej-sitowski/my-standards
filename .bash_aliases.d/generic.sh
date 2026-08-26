# ========================================
# GIT ALIASES
# ========================================
# Status & Staging
alias gs='git status'                                   # Show git status
alias ga='git add "$@"'                                 # Stage files
alias gac='git add $(git diff --name-only --cached)'    # Stage cached changes
alias gd='git diff "$@"'                                # Show differences

# Stashing
alias gst='git stash'                    # Stash changes
alias gstp='git stash pop'               # Restore stashed changes

# Commits
alias gc='git commit "$@"'               # Commit staged changes
alias gcan='git commit --amend --no-edit'  # Amend last commit

# Pushing
alias gp='git push'                      # Push to remote
alias gpu='git push'                     # Push with custom function
alias gpuf='git push "--force"'          # Force push

# Logs & Branches
alias glo='git log --oneline'            # Show commit history
alias gbs='git for-each-ref --sort=-committerdate refs/heads/ --format="%(committerdate:short) %(refname:short)"'  # List branches by date

# ========================================
# CUSTOM ALIASES
# ========================================
alias python=python3
alias src="source $HOME/.bashrc"
alias srcv="source venv/bin/activate"
alias srcdv="source .venv/bin/activate"
alias ff='setsid -f env MOZ_ENABLE_WAYLAND=1 GDK_BACKEND=wayland XDG_CURRENT_DESKTOP=ubuntu GTK_USE_PORTAL=0 firefox --new-instance --no-remote about:blank >/dev/null 2>&1'

# ========================================
# Docker ALIASES
# ========================================
alias de='docker exec -it'
alias dl='docker logs'                      # Show logs for a container
alias dlf='docker logs --tail 100 -f'       # Follow logs for a container
alias dr='docker restart'                   # Restart a container
alias dcu='docker compose up -d'            # Start services in detached mode
alias dcub='docker compose up -d --build'   # Start services in detached mode with build
alias dk='docker kill'           
alias lzd='lazydocker'            # Launch lazydocker

d() {
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        cat << 'EOF'
Docker commands (d <command>):
  
  Container Management:
    ps               - List containers (d ps)
    run              - Create and run a container (d run -it <image>)
    exec             - Run command in container (d exec -it <id> <cmd>)
    stop             - Stop a container (d stop <id>)
    start            - Start a container (d start <id>)
    restart          - Restart a container (d restart <id>)
    rm               - Remove a container (d rm <id>)
    
  Logging & Inspection:
    logs             - View logs (d logs <id>)
    logs -f          - Follow logs (d logs -f <id>)
    inspect          - Inspect container (d inspect <id>)
    
  Images:
    images           - List images (d images)
    rmi              - Remove image (d rmi <image>)
    pull             - Pull image (d pull <image>)
    build            - Build image (d build -t <tag> .)
    
  Shortcuts (aliases):
    de               - docker exec -it
    dl               - docker logs
    dlf              - docker logs --tail 100 -f
    dr               - docker restart
    dsh <id>         - docker exec -it <id> sh
    dcu              - docker-compose up -d
    dcub             - docker-compose up -d --build
    dcls             - docker container ls (formatted)
EOF
    else
        docker "$@"
    fi
}

dsh() {
    docker exec -it "$1" sh
}

alias dcls='docker container ls --format "{{.ID}}\t{{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}" \
  | sort -t$'\''\t'\'' -k2,2 \
  | awk -F'"'"'\t'"'"' '"'"'
BEGIN {
  printf "%-15s %-25s %-40s %-25s %s\n", "ID", "NAME", "IMAGE", "STATUS", "PORTS"
}
NF {
  gsub(/0\.0\.0\.0:|\[::\]:/, "", $5)
  gsub(/\/tcp|\/udp/, "", $5)
  port_count = split($5, ports, /, /)
  delete seen_ports
  deduped_ports = ""
  for (i = 1; i <= port_count; i++) {
    if (ports[i] != "" && !(ports[i] in seen_ports)) {
      seen_ports[ports[i]] = 1
      deduped_ports = deduped_ports ? deduped_ports ", " ports[i] : ports[i]
    }
  }
  $5 = deduped_ports
  if ($5 == "") $5 = "-"
  printf "%-15s %-25s %-40s %-25s %s\n", $1, $2, $3, $4, $5
}
'"'"''
