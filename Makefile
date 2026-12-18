.PHONY: build test demo grafico serve assets check clean
build:
	./bin/ara1541 --version
test:
	node --test tests/*.test.ts
demo:
	./bin/ara1541 demo
grafico:
	./bin/ara1541 grafico > assets/grafico.svg
serve:
	./bin/ara1541 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara1541 grafico > /tmp/ara1541-grafico-check.svg
	diff assets/grafico.svg /tmp/ara1541-grafico-check.svg
	./bin/ara1541 demo > /dev/null
	./bin/ara1541 notebook exemplo/notebook.json > /dev/null
clean:
	rm -rf node_modules dist __pycache__ tools/__pycache__
