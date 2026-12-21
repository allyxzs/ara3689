CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3689-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3689 demo
grafico:
	./bin/ara3689 grafico assets/grafico.svg
serve:
	./bin/ara3689 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3689 demo
	./bin/ara3689 grafico /tmp/ara3689-grafico.svg
	diff assets/grafico.svg /tmp/ara3689-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3689-bin
clean:
	rm -f bin/ara3689-bin
