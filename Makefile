.PHONY: install build link uninstall clean

# Directories
SUPERFLAG_DIR := $(HOME)/.superflag
CLAUDE_HOOKS_DIR := $(HOME)/.claude/hooks

# Files
FLAGS_YAML := flags.yaml
HOOK_PY := hooks/superflag.py

install: install-flags install-hook
	@echo "✓ SuperFlag instalado localmente"
	@echo "  - flags.yaml → ~/.superflag/flags.yaml"
	@echo "  - hook → ~/.claude/hooks/superflag.py"

install-flags:
	@echo "Instalando flags.yaml..."
	@mkdir -p $(SUPERFLAG_DIR)
	@cp -f $(FLAGS_YAML) $(SUPERFLAG_DIR)/$(FLAGS_YAML)
	@echo "✓ $(SUPERFLAG_DIR)/$(FLAGS_YAML) actualizado"

install-hook:
	@echo "Instalando hook de Python..."
	@mkdir -p $(CLAUDE_HOOKS_DIR)
	@cp -f $(HOOK_PY) $(CLAUDE_HOOKS_DIR)/superflag.py
	@chmod +x $(CLAUDE_HOOKS_DIR)/superflag.py
	@echo "✓ Hook instalado en $(CLAUDE_HOOKS_DIR)"

build:
	@echo "Compilando TypeScript..."
	@npm run build
	@echo "✓ Build completado"

link: build
	@echo "Creando enlace global..."
	@npm link
	@echo "✓ Comando 'superflag' enlazado globalmente"

uninstall:
	@echo "Desinstalando SuperFlag..."
	@rm -f $(SUPERFLAG_DIR)/$(FLAGS_YAML)
	@rm -f $(CLAUDE_HOOKS_DIR)/superflag.py
	@echo "✓ Archivos eliminados"

clean:
	@echo "Limpiando archivos compilados..."
	@rm -rf dist node_modules
	@echo "✓ Limpieza completada"

help:
	@echo "SuperFlag - Makefile"
	@echo ""
	@echo "Targets disponibles:"
	@echo "  make install        - Instala flags.yaml y hook (sobrescribe)"
	@echo "  make install-flags  - Solo instala flags.yaml"
	@echo "  make install-hook   - Solo instala el hook"
	@echo "  make build          - Compila TypeScript"
	@echo "  make link           - Build + npm link global"
	@echo "  make uninstall      - Elimina configuraciones"
	@echo "  make clean          - Limpia dist/ y node_modules/"
	@echo "  make help           - Muestra esta ayuda"