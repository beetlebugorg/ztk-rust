# Builds the examples into dist/ and runs their checks in ztk.
#
#   make          build each example
#   make test     run the checks (ZTK names the ztk program)
#   make run APP=hello
APPS = hello sheet vector escape gallery
OUT = target/wasm32-unknown-unknown/release
ZTK ?= ztk
APP ?= hello

all:
	cargo build --release --target wasm32-unknown-unknown --workspace --exclude ztk
	mkdir -p dist
	for app in $(APPS); do cp $(OUT)/$$app.wasm dist/$$app.wasm; done

test: all
	ZTK=$(ZTK) tests/run.sh

run: all
	$(ZTK) dist/$(APP).wasm

clean:
	rm -rf dist shots target

.PHONY: all test run clean
