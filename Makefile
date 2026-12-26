CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4555-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4555 demo
grafico:
	./bin/ara4555 grafico assets/grafico.svg
serve:
	./bin/ara4555 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4555 demo
	./bin/ara4555 grafico /tmp/ara4555-grafico.svg
	diff assets/grafico.svg /tmp/ara4555-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4555-bin
clean:
	rm -f bin/ara4555-bin
