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
alias ff='setsid -f env MOZ_ENABLE_WAYLAND=1 GDK_BACKEND=wayland XDG_CURRENT_DESKTOP=ubuntu GTK_USE_PORTAL=0 firefox --new-instance --no-remote about:blank >/dev/null 2>&1'

# ========================================
# Docker ALIASES
# ========================================
alias de='docker exec -it'
alias dl='docker logs'                 # Show logs for a container
alias dlf='docker logs -f'             # Follow logs for a container
alias dr='docker restart'              # Restart a container

dsh() {
    docker exec -it "$1" sh
}

alias dcls='docker container ls --format "{{.ID}}\t{{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}" \
  | awk -F'"'"'\t'"'"' '"'"'BEGIN{ printf "%-15s %-35s %-50s %-30s %s\n","ID","NAME","IMAGE","STATUS","PORTS" }
    NF{
      gsub(/0\.0\.0\.0:|(\[::\]:)/,"",$5);
      gsub(/\/tcp|\/udp/,"",$5);
      n=split($5,a,", "); ports=""; seen="";
      for(i=1;i<=n;i++) {
        if(a[i]~/->/ && index(seen,a[i])==0) {
          if(ports) ports=ports", "; ports=ports a[i]; seen=seen a[i] " "
        }
      }
      if(!ports) ports="-"
      printf "%-15s %-35s %-50s %-30s %s\n",$1,$2,$3,$4,ports
    }'"'"''
