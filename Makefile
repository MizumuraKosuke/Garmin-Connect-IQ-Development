.PHONY: dev build run debug test clean watch

dev:
	@./dev.sh

build:
	@./build.sh

run:
	@./dev.sh
	@./build.sh --run

debug:
	@./debug.sh

watch:
	@./watch.sh

clean:
	@./clean.sh

setup:
	@chmod +x *.sh
	@echo "✅ Scripts ready!"

# VS Code tasks
vscode-build:
	@code --task Build

vscode-run: 
	@code --task "Build & Run"

vscode-debug:
	@code --task Debug