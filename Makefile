SCRIPT_NAME := pzsave
INSTALL_DIR := $(HOME)/.local/bin

.PHONY: all install uninstall help

all: help

help:
	@echo "Usage:"
	@echo "  make install      Install $(SCRIPT_NAME) to $(INSTALL_DIR)"
	@echo "  make uninstall    Remove $(SCRIPT_NAME) from $(INSTALL_DIR)"

install:
	@mkdir -p $(INSTALL_DIR)
	@install -m 755 $(SCRIPT_NAME) $(INSTALL_DIR)/$(SCRIPT_NAME)
	@echo "✅  Installed $(SCRIPT_NAME) to $(INSTALL_DIR)"
	@echo ""
	@if ! echo "$$PATH" | grep -q "$(INSTALL_DIR)"; then \
		echo "⚠️   $(INSTALL_DIR) no está en tu PATH."; \
		echo "    Añade esta línea a tu ~/.bashrc o ~/.zshrc:"; \
		echo "    export PATH=\"$(INSTALL_DIR):\$$PATH\""; \
	fi

uninstall:
	@if [ -f $(INSTALL_DIR)/$(SCRIPT_NAME) ]; then \
		rm $(INSTALL_DIR)/$(SCRIPT_NAME); \
		echo "🗑️   Desinstalado $(SCRIPT_NAME) de $(INSTALL_DIR)"; \
	else \
		echo "ℹ️   $(SCRIPT_NAME) no está instalado en $(INSTALL_DIR)"; \
	fi
