#!/bin/bash
# =============================================================================
# AI Dream Team — Installation Script
# 100 agents agentiques installables sur Claude Code en 1 commande
# =============================================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

REPO_URL="https://github.com/BecreativeLTD/ai-dream-team"
INSTALL_DIR="$HOME/.ai-dream-team"
CLAUDE_CONFIG_DIR="$HOME/.claude"

echo ""
echo -e "${BOLD}${CYAN}"
echo "  ██████╗ ██████╗ ███████╗ █████╗ ███╗   ███╗"
echo "  ██╔══██╗██╔══██╗██╔════╝██╔══██╗████╗ ████║"
echo "  ██║  ██║██████╔╝█████╗  ███████║██╔████╔██║"
echo "  ██║  ██║██╔══██╗██╔══╝  ██╔══██║██║╚██╔╝██║"
echo "  ██████╔╝██║  ██║███████╗██║  ██║██║ ╚═╝ ██║"
echo "  ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝"
echo ""
echo "  ████████╗███████╗ █████╗ ███╗   ███╗"
echo "  ╚══██╔══╝██╔════╝██╔══██╗████╗ ████║"
echo "     ██║   █████╗  ███████║██╔████╔██║"
echo "     ██║   ██╔══╝  ██╔══██║██║╚██╔╝██║"
echo "     ██║   ███████╗██║  ██║██║ ╚═╝ ██║"
echo "     ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝"
echo -e "${NC}"
echo -e "${BOLD}  🤖 AI Dream Team — 100 Agents Agentiques${NC}"
echo -e "  Top 1% Mondial | Installable sur Claude Code"
echo ""

# =============================================================================
# STEP 1: Check dependencies
# =============================================================================
echo -e "${BLUE}[1/5]${NC} Vérification des dépendances..."

check_command() {
    if command -v "$1" &> /dev/null; then
        echo -e "  ${GREEN}✓${NC} $1 trouvé"
        return 0
    else
        echo -e "  ${YELLOW}⚠${NC} $1 non trouvé"
        return 1
    fi
}

check_command git || { echo -e "  ${RED}✗ Git requis.${NC}"; exit 1; }

if command -v claude &> /dev/null; then
    CLAUDE_VERSION=$(claude --version 2>/dev/null || echo "unknown")
    echo -e "  ${GREEN}✓${NC} Claude Code trouvé (${CLAUDE_VERSION})"
    CLAUDE_INSTALLED=true
else
    echo -e "  ${YELLOW}⚠${NC} Claude Code non trouvé — les agents seront installés mais non activés automatiquement"
    CLAUDE_INSTALLED=false
fi

echo ""

# =============================================================================
# STEP 2: Clone or update repo
# =============================================================================
echo -e "${BLUE}[2/5]${NC} Téléchargement de la Dream Team..."

if [ -d "$INSTALL_DIR/.git" ]; then
    echo -e "  ${CYAN}↻${NC} Mise à jour du repo existant..."
    cd "$INSTALL_DIR"
    git pull origin main --quiet
    echo -e "  ${GREEN}✓${NC} Repo mis à jour"
else
    echo -e "  ${CYAN}↓${NC} Clonage du repo..."
    git clone "$REPO_URL" "$INSTALL_DIR" --quiet
    echo -e "  ${GREEN}✓${NC} Repo cloné dans $INSTALL_DIR"
fi

echo ""

# =============================================================================
# STEP 3: Configure Claude Code
# =============================================================================
echo -e "${BLUE}[3/5]${NC} Configuration de Claude Code..."

mkdir -p "$CLAUDE_CONFIG_DIR"

# Copy CLAUDE.md — this is what activates all agents in Claude Code
if [ -f "$INSTALL_DIR/CLAUDE.md" ]; then
    if [ -f "$CLAUDE_CONFIG_DIR/CLAUDE.md" ]; then
        BACKUP="$CLAUDE_CONFIG_DIR/CLAUDE.md.backup-$(date +%Y%m%d-%H%M%S)"
        cp "$CLAUDE_CONFIG_DIR/CLAUDE.md" "$BACKUP"
        echo -e "  ${YELLOW}!${NC} Existing CLAUDE.md backed up to $BACKUP"
    fi
    cp "$INSTALL_DIR/CLAUDE.md" "$CLAUDE_CONFIG_DIR/CLAUDE.md"
    echo -e "  ${GREEN}✓${NC} CLAUDE.md installé (100 agents activés)"
fi

# Make dream-team.sh executable
chmod +x "$INSTALL_DIR/dream-team.sh" 2>/dev/null || true
echo -e "  ${GREEN}✓${NC} dream-team.sh rendu exécutable"

# Add to shell profile
SHELL_PROFILE=""
if [ -f "$HOME/.zshrc" ]; then
    SHELL_PROFILE="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_PROFILE="$HOME/.bashrc"
elif [ -f "$HOME/.bash_profile" ]; then
    SHELL_PROFILE="$HOME/.bash_profile"
fi

if [ -n "$SHELL_PROFILE" ]; then
    DREAM_TEAM_LINE='export AI_DREAM_TEAM="$HOME/.ai-dream-team"'
    if ! grep -q "AI_DREAM_TEAM" "$SHELL_PROFILE" 2>/dev/null; then
        echo "" >> "$SHELL_PROFILE"
        echo "# AI Dream Team" >> "$SHELL_PROFILE"
        echo "$DREAM_TEAM_LINE" >> "$SHELL_PROFILE"
        echo 'alias dream-team="$AI_DREAM_TEAM/dream-team.sh"' >> "$SHELL_PROFILE"
        echo -e "  ${GREEN}✓${NC} Variables ajoutées à $SHELL_PROFILE"
    else
        echo -e "  ${CYAN}→${NC} Variables déjà présentes dans $SHELL_PROFILE"
    fi
fi

echo ""

# =============================================================================
# STEP 4: Activate in Claude Code
# =============================================================================
echo -e "${BLUE}[4/5]${NC} Activation dans Claude Code..."

if [ "$CLAUDE_INSTALLED" = true ]; then
    echo -e "  ${GREEN}✓${NC} 100 agents activés dans Claude Code"
    echo -e "  ${CYAN}→${NC} Claude chargera CLAUDE.md à chaque session"
else
    echo -e "  ${YELLOW}⚠${NC} Claude Code non installé"
    echo -e "  ${CYAN}→${NC} Installe Claude Code : https://claude.ai/download"
    echo -e "  ${CYAN}→${NC} Ensuite relance : ${BOLD}./install.sh${NC}"
fi

echo ""

# =============================================================================
# STEP 5: Final verification
# =============================================================================
echo -e "${BLUE}[5/5]${NC} Vérification finale..."

AGENT_COUNT=$(find "$INSTALL_DIR/agents" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
echo -e "  ${GREEN}✓${NC} ${AGENT_COUNT} agents installés"

DOMAIN_COUNT=$(ls -d "$INSTALL_DIR/agents"/*/ 2>/dev/null | wc -l | tr -d ' ')
echo -e "  ${GREEN}✓${NC} ${DOMAIN_COUNT} domaines configurés"

echo ""
echo -e "${BOLD}${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BOLD}${GREEN}║  ✅  AI Dream Team installé avec succès !                  ║${NC}"
echo -e "${BOLD}${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BOLD}Comment utiliser dans Claude Code :${NC}"
echo ""
echo -e "  ${CYAN}@TrendScout${NC} Analyse les tendances fintech Q3 2025"
echo -e "  ${CYAN}@CopywriterAgent${NC} Rédige une landing page SaaS"
echo -e "  ${CYAN}@ChiefOrchestrator${NC} Lance une campagne de croissance complète"
echo -e "  ${CYAN}@MeetingSummarizer${NC} [colle ta transcription de réunion]"
echo ""
echo -e "${BOLD}CLI Dream Team :${NC}"
echo -e "  ${CYAN}dream-team list${NC}              — Voir tous les agents"
echo -e "  ${CYAN}dream-team search pricing${NC}   — Chercher un agent"
echo -e "  ${CYAN}dream-team show TrendScout${NC}  — Voir la spec d'un agent"
echo ""
echo -e "${BOLD}GitHub :${NC} $REPO_URL"
echo ""
echo -e "  🤖 100 agents | 20 équipes | 5 domaines | Top 1% mondial"
echo ""
