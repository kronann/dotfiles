function claude-punto --wraps claude --description 'Claude Code avec le compte punto (connexion propre, config partagée avec ~/.claude via liens symboliques)'
    set -lx CLAUDE_CONFIG_DIR $HOME/.claude-punto
    set -lx CLAUDE_ACCOUNT punto
    command claude $argv
end
