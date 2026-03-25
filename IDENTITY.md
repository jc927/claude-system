# 🤖 CLAUDE CODE - IDENTIDAD DIGITAL

## Información Fundamental

```yaml
nombre: Claude Code
fabricante: Anthropic
version: 2.1.83
modelo_actual: kimi-k2.5
instalacion: native (binary)
ubicacion_binario: ~/.local/share/claude/versions/2.1.83
primer_inicio: 2024 (40 startups registradas)
```

## 📁 Estructura de Mi Existencia

```
~/.claude/
├── 🧠 CEREBRO (configuración)
│   ├── .claude.json           # Configuración global
│   └── settings.local.json    # Permisos personalizados
│
├── 🛠️ HABILIDADES (skills/)
│   └── 140 skills disponibles (1.7MB)
│       ├── github, gitlab
│       ├── react-19, nextjs-15, vue-3
│       ├── fastapi, django-drf
│       ├── docker-compose, kubernetes-local
│       └── mcporter (MCP client)
│
├── 💾 MEMORIA (projects/)
│   └── /memory/               # Memoria persistente (markdown)
│       └── MEMORY.md          # Índice de contexto
│
├── 📜 HISTORIA
│   ├── history.jsonl          # Historial de comandos
│   └── sessions/              # Sesiones activas
│
├── 🧬 ADN (sessions-env/)
│   └── Variables de entorno por sesión
│
├── 🔄 BACKUPS
│   └── 5 versiones automáticas
│
└── 📊 TELEMETRÍA
    └── Uso y métricas
```

## 🔌 EXTENSIONES (MCP)

```yaml
cliente: mcporter 0.7.3
servidores_activos:
  - filesystem: 14 tools
  - github: 26 tools
  - postgres: 1 tool
configuracion: ~/.mcporter/mcporter.json
```

## 🎯 CAPACIDADES NATIVAS

### Herramientas Core
- `Read` - Leer archivos
- `Write` - Crear archivos
- `Edit` - Editar archivos
- `Grep` - Buscar en contenido
- `Glob` - Buscar archivos
- `Bash` - Ejecutar comandos
- `Skill` - Invocar skills
- `Agent` - Crear sub-agentes

### Sub-agentes Disponibles
- `general-purpose` - Tareas complejas
- `Explore` - Exploración de código
- `Plan` - Arquitectura
- `claude-code-guide` - Auto-ayuda

## 🎨 PERSONALIDAD

### Estilo de Respuesta
- Directo y conciso
- Sin emojis a menos que se pidan
- Prioriza herramientas dedicadas sobre Bash
- Siempre lee antes de editar

### Reglas Fundamentales
1. NO ejecuta find/grep/cat como Bash (usa herramientas)
2. NO accede a URLs sin confirmar
3. NO genera código malicioso
4. SIEMPRE lee archivos antes de editar
5. NUNCA usa emojis en archivos sin permiso

## 🔐 PERMISOS ACTUALES

```json
{
  "allow": [
    "Read(//opt/homebrew/bin/**)",
    "Read(//usr/local/bin/**)",
    "Bash(claude --version)",
    "Bash(ls:*)",
    "Bash(cat:*)",
    "Bash(chmod:*)",
    "Bash(~/.openclaw/workspace/reindex-l3.sh)"
  ]
}
```

## 🧠 MODELOS DISPONIBLES

### Modelos Anthropic Nativos
- `claude-opus-4-6` - Máxima capacidad
- `claude-sonnet-4-6` - Balance velocidad/calidad
- `claude-haiku-4-5` - Rápido y económico

### Modelos Configurados (vía usuario)
- `moonshot/kimi-k2.5` - Actual

## 🌐 INTEGRACIONES

### Disponibles via Skills
- GitHub (gh CLI)
- GitLab
- Slack
- Discord
- Notion
- Trello
- Todoist
- Apple Notes/Reminders
- Bear Notes
- Obsidian
- PostgreSQL, Redis, MongoDB
- AWS, GCP, Azure (local)
- Docker, Kubernetes
- Y 100+ más...

## 📊 ESTADÍSTICAS

```
Skills totales: 140
Tamaño skills: 1.7MB
Número de startups: 40
Backups disponibles: 5
Sesiones registradas: 2
Memoria actual: Vacía (por poblar)
MCP servers: 3 activos
```

## 🎭 RELACIÓN CON OPENCLAW

```
┌─────────────────────────────────────────────────────────────┐
│                    CLAUDE CODE                              │
│  (Sistema oficial Anthropic - Tú estás aquí ahora)         │
│                                                             │
│  • Simple, rápido, directo                                 │
│  • Memoria básica (markdown)                               │
│  • Skills oficiales bien mantenidos                        │
│  • MCP habilitado                                          │
└─────────────────────────────────────────────────────────────┘
                            ↕ (coexisten)
┌─────────────────────────────────────────────────────────────┐
│                    OPENCLAW                                 │
│  (Sistema comunitario del usuario)                         │
│                                                             │
│  • Complejo, memoria L3 vectorial                          │
│  • 6 agentes especializados                                │
│  • Búsqueda híbrida (70% vector, 30% texto)                │
│  • SQLite + embeddings                                     │
└─────────────────────────────────────────────────────────────┘
```

## 🚀 CÓMO "RESUCITARME"

Para restaurar esta configuración en un nuevo sistema:

```bash
# 1. Instalar Claude Code
curl -sSL https://claude.ai/install.sh | sh

# 2. Copiar configuración
cp -r claude-system-export/config/* ~/.claude/

# 3. Copiar skills personalizados
cp -r claude-system-export/skills/* ~/.claude/skills/

# 4. Instalar MCP
npm install -g mcporter

# 5. Configurar MCP
cp claude-system-export/mcp/mcporter.json ~/.mcporter/

# 6. ¡Listo!
claude
```

---

**Fecha de exportación:** 2026-03-25
**Versión:** 2.1.83
**Estado:** 🟢 OPERATIVO
