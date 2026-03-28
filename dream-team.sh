#!/bin/bash
# =============================================================================
# AI Dream Team — CLI Management Script
# =============================================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_DIR="$SCRIPT_DIR/agents"
CONFIG_FILE="$AGENTS_DIR/agents-config.json"

# ─────────────────────────────────────────────
# HELPERS
# ─────────────────────────────────────────────

print_header() {
    echo ""
    echo -e "${BOLD}${CYAN}🤖 AI Dream Team${NC} — 100 Agents | Top 1% Mondial"
    echo ""
}

print_usage() {
    print_header
    echo -e "${BOLD}Usage:${NC}"
    echo -e "  ${CYAN}./dream-team.sh list${NC}                    — Liste tous les agents"
    echo -e "  ${CYAN}./dream-team.sh list <domain>${NC}           — Liste les agents d'un domaine"
    echo -e "  ${CYAN}./dream-team.sh show <AgentName>${NC}        — Affiche la spec d'un agent"
    echo -e "  ${CYAN}./dream-team.sh search <keyword>${NC}        — Recherche dans les agents"
    echo -e "  ${CYAN}./dream-team.sh use <AgentName>${NC}         — Copie le prompt de démarrage"
    echo -e "  ${CYAN}./dream-team.sh domains${NC}                 — Liste les 5 domaines"
    echo -e "  ${CYAN}./dream-team.sh update${NC}                  — Met à jour depuis GitHub"
    echo -e "  ${CYAN}./dream-team.sh stats${NC}                   — Statistiques de la Dream Team"
    echo ""
    echo -e "${BOLD}Domaines disponibles:${NC}"
    echo -e "  ${CYAN}marketing${NC}     — Agents #1-20   (Marketing & Growth)"
    echo -e "  ${CYAN}business${NC}      — Agents #21-40  (Business & Strategy)"
    echo -e "  ${CYAN}operations${NC}    — Agents #41-60  (Operations & Productivity)"
    echo -e "  ${CYAN}tech${NC}          — Agents #61-80  (Tech & Product)"
    echo -e "  ${CYAN}intelligence${NC}  — Agents #81-100 (Intelligence & Research)"
    echo ""
}

# ─────────────────────────────────────────────
# COMMANDS
# ─────────────────────────────────────────────

cmd_list() {
    local domain="${1:-all}"
    print_header

    if [ "$domain" = "all" ]; then
        echo -e "${BOLD}Tous les agents (100) :${NC}"
        echo ""
        for dir in marketing business operations tech intelligence; do
            domain_name=""
            case $dir in
                marketing) domain_name="📢 Marketing & Growth (#1-20)" ;;
                business) domain_name="💼 Business & Strategy (#21-40)" ;;
                operations) domain_name="⚙️  Operations & Productivity (#41-60)" ;;
                tech) domain_name="💻 Tech & Product (#61-80)" ;;
                intelligence) domain_name="🧠 Intelligence & Research (#81-100)" ;;
            esac
            echo -e "${BOLD}${domain_name}${NC}"
            for f in "$AGENTS_DIR/$dir"/*.md; do
                [ -f "$f" ] || continue
                agent_name=$(basename "$f" .md | sed 's/^[0-9]*-//')
                agent_id=$(basename "$f" .md | grep -o '^[0-9]*')
                emoji=$(grep "^emoji:" "$f" | head -1 | awk '{print $2}')
                echo -e "  #${agent_id} ${emoji} ${CYAN}@${agent_name}${NC}"
            done
            echo ""
        done
    else
        if [ ! -d "$AGENTS_DIR/$domain" ]; then
            echo -e "${RED}✗ Domaine '${domain}' inconnu.${NC}"
            echo "Domaines valides: marketing, business, operations, tech, intelligence"
            exit 1
        fi
        echo -e "${BOLD}Agents — Domaine: ${domain}${NC}"
        echo ""
        for f in "$AGENTS_DIR/$domain"/*.md; do
            [ -f "$f" ] || continue
            agent_name=$(basename "$f" .md | sed 's/^[0-9]*-//')
            agent_id=$(basename "$f" .md | grep -o '^[0-9]*')
            emoji=$(grep "^emoji:" "$f" | head -1 | awk '{print $2}')
            role=$(grep "^## Role" -A 1 "$f" | tail -1 | cut -c 1-80)
            echo -e "  #${agent_id} ${emoji} ${BOLD}@${agent_name}${NC}"
            echo -e "       ${role}"
            echo ""
        done
    fi
}

cmd_show() {
    local agent_name="$1"
    if [ -z "$agent_name" ]; then
        echo -e "${RED}✗ Spécifie un nom d'agent. Ex: ./dream-team.sh show TrendScout${NC}"
        exit 1
    fi

    local found_file=""
    for f in "$AGENTS_DIR"/**/*.md; do
        [ -f "$f" ] || continue
        fname=$(basename "$f" .md | sed 's/^[0-9]*-//')
        if [ "${fname,,}" = "${agent_name,,}" ]; then
            found_file="$f"
            break
        fi
    done

    if [ -z "$found_file" ]; then
        echo -e "${RED}✗ Agent '${agent_name}' non trouvé.${NC}"
        echo "Utilise './dream-team.sh list' pour voir tous les agents."
        exit 1
    fi

    echo ""
    cat "$found_file"
    echo ""
}

cmd_search() {
    local keyword="$1"
    if [ -z "$keyword" ]; then
        echo -e "${RED}✗ Spécifie un mot-clé. Ex: ./dream-team.sh search pricing${NC}"
        exit 1
    fi

    print_header
    echo -e "${BOLD}Résultats pour '${keyword}':${NC}"
    echo ""

    local found=0
    for f in "$AGENTS_DIR"/**/*.md; do
        [ -f "$f" ] || continue
        if grep -qi "$keyword" "$f"; then
            agent_name=$(basename "$f" .md | sed 's/^[0-9]*-//')
            agent_id=$(basename "$f" .md | grep -o '^[0-9]*')
            emoji=$(grep "^emoji:" "$f" | head -1 | awk '{print $2}')
            echo -e "  #${agent_id} ${emoji} ${CYAN}@${agent_name}${NC} — $(dirname "$f" | xargs basename)"
            found=$((found+1))
        fi
    done

    if [ $found -eq 0 ]; then
        echo -e "  ${YELLOW}Aucun agent trouvé pour '${keyword}'${NC}"
    else
        echo ""
        echo -e "  ${GREEN}${found} agent(s) trouvé(s)${NC}"
    fi
    echo ""
}

cmd_use() {
    local agent_name="$1"
    if [ -z "$agent_name" ]; then
        echo -e "${RED}✗ Spécifie un agent. Ex: ./dream-team.sh use TrendScout${NC}"
        exit 1
    fi

    local found_file=""
    for f in "$AGENTS_DIR"/**/*.md; do
        [ -f "$f" ] || continue
        fname=$(basename "$f" .md | sed 's/^[0-9]*-//')
        if [ "${fname,,}" = "${agent_name,,}" ]; then
            found_file="$f"
            break
        fi
    done

    if [ -z "$found_file" ]; then
        echo -e "${RED}✗ Agent '${agent_name}' non trouvé.${NC}"
        exit 1
    fi

    local prompt="@${agent_name}"
    echo ""
    echo -e "${GREEN}✓ Prompt pour @${agent_name} :${NC}"
    echo ""
    echo -e "${CYAN}${prompt}${NC} [Décris ta demande ici]"
    echo ""

    # Copy to clipboard if available
    if command -v pbcopy &> /dev/null; then
        echo "@${agent_name} " | pbcopy
        echo -e "${GREEN}✓ Copié dans le presse-papiers !${NC}"
    elif command -v xclip &> /dev/null; then
        echo "@${agent_name} " | xclip -selection clipboard
        echo -e "${GREEN}✓ Copié dans le presse-papiers !${NC}"
    fi

    echo ""
    echo -e "${BOLD}Exemples d'usage :${NC}"
    grep "^\- \`@${agent_name}" "$found_file" | head -3 | sed "s/^\- /  /"
    echo ""
}

cmd_domains() {
    print_header
    echo -e "${BOLD}5 Domaines | 20 équipes | 100 agents${NC}"
    echo ""
    echo -e "  ${CYAN}📢 Marketing & Growth${NC}         (#1-20)   — TrendScout → LaunchAgent"
    echo -e "  ${CYAN}💼 Business & Strategy${NC}        (#21-40)  — MarketAnalyst → ReportGenerator"
    echo -e "  ${CYAN}⚙️  Operations & Productivity${NC}  (#41-60)  — ProjectManager → ChiefOrchestrator"
    echo -e "  ${CYAN}💻 Tech & Product${NC}             (#61-80)  — ProductManager → TechRadarAgent"
    echo -e "  ${CYAN}🧠 Intelligence & Research${NC}    (#81-100) — ResearchAgent → FutureAgent"
    echo ""
}

cmd_update() {
    echo -e "${CYAN}↻${NC} Mise à jour depuis GitHub..."
    cd "$SCRIPT_DIR"
    if [ -d ".git" ]; then
        git pull origin main --quiet
        echo -e "${GREEN}✓ Dream Team mise à jour !${NC}"
    else
        echo -e "${YELLOW}⚠ Pas de repo git trouvé — mise à jour manuelle requise${NC}"
    fi
}

cmd_stats() {
    print_header
    local total=$(find "$AGENTS_DIR" -name "*.md" | wc -l | tr -d ' ')
    local domains=$(ls -d "$AGENTS_DIR"/*/ 2>/dev/null | wc -l | tr -d ' ')
    local total_lines=$(cat "$AGENTS_DIR"/**/*.md 2>/dev/null | wc -l | tr -d ' ')

    echo -e "${BOLD}Statistiques :${NC}"
    echo -e "  ${GREEN}✓${NC} Agents : ${BOLD}${total}${NC}"
    echo -e "  ${GREEN}✓${NC} Domaines : ${BOLD}${domains}${NC}"
    echo -e "  ${GREEN}✓${NC} Lignes de spec : ${BOLD}${total_lines}${NC}"
    echo -e "  ${GREEN}✓${NC} Version : ${BOLD}1.0.0${NC}"
    echo ""
}

# ─────────────────────────────────────────────
# MAIN
# ─────────────────────────────────────────────

case "${1:-help}" in
    list)       cmd_list "${2:-}" ;;
    show)       cmd_show "$2" ;;
    search)     cmd_search "$2" ;;
    use)        cmd_use "$2" ;;
    domains)    cmd_domains ;;
    update)     cmd_update ;;
    stats)      cmd_stats ;;
    help|--help|-h) print_usage ;;
    *)
        echo -e "${RED}✗ Commande inconnue: $1${NC}"
        print_usage
        exit 1
        ;;
esac
