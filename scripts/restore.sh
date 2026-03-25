#!/bin/bash
# Script de restauración de Claude Code System
# Uso: ./restore.sh

set -e

echo "🤖 Restaurando Claude Code System..."
echo ""

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Verificar Claude Code instalado
if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}⚠️  Claude Code no encontrado. Instalando...${NC}"
    curl -sSL https://claude.ai/install.sh | sh
fi

# Crear directorios
echo -e "${GREEN}📁 Creando estructura de directorios...${NC}"
mkdir -p ~/.claude/{skills,projects,memory}
mkdir -p ~/.mcporter

# Restaurar configuración
echo -e "${GREEN}⚙️  Restaurando configuración...${NC}"
if [ -f "config/settings.local.json" ]; then
    cp config/settings.local.json ~/.claude/
    echo "  ✓ settings.local.json"
fi

# Restaurar MCP
echo -e "${GREEN}🔌 Configurando MCP...${NC}"
if [ -f "mcp/mcporter-config.json" ]; then
    cp mcp/mcporter-config.json ~/.mcporter/mcporter.json
    echo "  ✓ mcporter.json"
fi

# Instalar mcporter si no existe
if ! command -v mcporter &> /dev/null; then
    echo -e "${YELLOW}📦 Instalando mcporter...${NC}"
    npm install -g mcporter
fi

# Copiar skills esenciales
echo -e "${GREEN}🛠️  Copiando skills...${NC}"
if [ -d "skills/core" ]; then
    cp -r skills/core/* ~/.claude/skills/ 2>/dev/null || true
    echo "  ✓ Skills esenciales"
fi

# Verificar instalación
echo ""
echo -e "${GREEN}✅ Verificación:${NC}"
echo "  Claude Code: $(claude --version 2>/dev/null || echo 'No encontrado')"
echo "  mcporter: $(mcporter --version 2>/dev/null || echo 'No encontrado')"
echo "  MCP Servers: $(mcporter list 2>/dev/null | grep -c ' Listed ' || echo '0')"

echo ""
echo -e "${GREEN}🎉 Restauración completa!${NC}"
echo ""
echo "Próximos pasos:"
echo "  1. Configura tu token de GitHub: export GITHUB_TOKEN='tu_token'"
echo "  2. Inicia Claude Code: claude"
echo "  3. Verifica MCP: mcporter list"
echo ""
