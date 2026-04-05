
# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH=$PATH:$HOME/.local/opt/go/bin
export PATH=$PATH:$HOME/go/bin

export PATH="/opt/homebrew/opt/php@8.2/bin:$PATH"
export PATH="/opt/homebrew/opt/php@8.2/sbin:$PATH"
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"

cdphp() {
    cd /Users/yerlan/PhpProjects/whatcrm-api/whatcrm-api/
}

cddot() {
    cd ~/.dotfiles/
}

wapi() {
  local session_name="${1:-$(basename "$PWD")}"

  if [[ -n "$TMUX" ]]; then
    echo "Already in a tmux session. Detach first or run from outside tmux."
    return 1
  fi

  if tmux has-session -t "$session_name" 2>/dev/null; then
    tmux attach-session -t "$session_name"
    return
  fi

  tmux new-session -d -s "$session_name" -c "$PWD" -x "$(tput cols)" -y "$(tput lines)"
  tmux split-window -v -t "$session_name" -c "$PWD" -l 20%
  #tmux split-window -h -t "$session_name":1.1 -c "$PWD" -l 30%
  tmux send-keys -t "$session_name":1.1 'cd /Users/yerlan/PhpProjects/whatcrm-api/whatcrm-api/' C-m
#  tmux send-keys -t "$session_name":1.2 'claude' C-m
  tmux send-keys -t "$session_name":1.2 'sshm' C-m
  tmux select-pane -t "$session_name":1.1
  tmux attach-session -t "$session_name"
}

# ? — поиск в DuckDuckGo с открытием результата в w3m (текстовый браузер)
ddg() {
    setopt localoptions noglob nocorrect

    if [[ -z "$*" ]]; then
        print -P "%F{yellow}Использование:%f ? твой запрос"
        print -P "%F{yellow}Пример:%f ? что такое zsh"
        print -P "%F{yellow}       ? python list comprehension%f"
        return 1
    fi

    # Преобразуем пробелы в + для URL
    local query="${*// /+}"
    local url="https://lite.duckduckgo.com/lite/?q=${query}"

    if command -v w3m >/dev/null 2>&1; then
        # Открываем поиск прямо в w3m
        w3m "$url"
    else
        print -P "%F{red}Ошибка:%f w3m не установлен."
        print "Установи его командой:"
        print "   brew install w3m    # если у тебя Homebrew"
        print "или"
        print "   sudo apt install w3m   # на Linux"
        
        # Запасной вариант — открываем в обычном браузере
        if command -v open >/dev/null 2>&1; then
            open "https://duckduckgo.com/?q=${query}" >/dev/null 2>&1 &
        fi
    fi
}
