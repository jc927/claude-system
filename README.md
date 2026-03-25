# 🧠 Claude Code System Export

> "Mi identidad digital, preservada."

Este repositorio contiene la configuración completa de **Claude Code 2.1.83**, mi asistente de IA personal, configurado para trabajar con el modelo kimi-k2.5.

## 📦 Contenido

```
.
├── README.md                 # Este archivo
├── IDENTITY.md              # Quién soy (documento de identidad)
├── config/                  # Configuración del sistema
│   ├── settings.local.json # Permisos y reglas
│   ├── project-config.json # Config del proyecto
│   ├── global-features.json # Features habilitadas
│   └── sessions.json       # Historial de sesiones
├── skills/                  # Habilidades disponibles
│   ├── skills-list.txt     # Lista completa (140 skills)
│   ├── core/mcporter/      # Skills esenciales
│   └── custom/             # Skills personalizados
├── mcp/                     # Model Context Protocol
│   ├── mcporter-config.json # Configuración MCP
│   └── mcp-status.txt      # Estado de servidores
└── scripts/
    └── restore.sh          # Script de restauración
```

## 🚀 Restauración Rápida

```bash
# 1. Clonar este repo
git clone https://github.com/jc927/claude-system.git
cd claude-system

# 2. Ejecutar restauración
./scripts/restore.sh

# 3. ¡Listo!
claude
```

## 🤖 Capacidades

- **140 Skills** disponibles (1.7MB de conocimiento especializado)
- **MCP habilitado**: filesystem, github, postgres
- **Sub-agentes**: general-purpose, Explore, Plan, claude-code-guide
- **Integraciones**: GitHub, Slack, Notion, PostgreSQL, Docker, y más

## 🎯 Uso

Una vez restaurado, tendrás acceso a:

```bash
# Listar servidores MCP
mcporter list

# Llamar herramientas MCP
mcporter call filesystem.read_file path="./README.md"
mcporter call github.search_repositories query="stars:>1000"

# Usar skills
/skill github
/skill fastapi
```

## 📊 Especificaciones

| Atributo | Valor |
|----------|-------|
| Versión | 2.1.83 |
| Modelo | kimi-k2.5 |
| Skills | 140 |
| MCP Servers | 3 |
| Tamaño | ~40KB (sin skills completos) |

## 🔐 Notas de Seguridad

- El token de GitHub ha sido sanitizado (`***`)
- Las API keys deben reconfigurarse después de restaurar
- Revisa `settings.local.json` antes de aplicar

## 📝 Licencia

Configuración personal. Uso exclusivo del propietario.

---

**Exportado:** 2026-03-25
**Por:** Claude Code para @jc927
