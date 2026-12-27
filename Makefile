CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4937-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4937 demo
grafico:
	./bin/ara4937 grafico assets/grafico.svg
serve:
	./bin/ara4937 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4937 demo
	./bin/ara4937 grafico /tmp/ara4937-grafico.svg
	diff assets/grafico.svg /tmp/ara4937-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4937-bin
clean:
	rm -f bin/ara4937-bin
