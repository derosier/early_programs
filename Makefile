# Builds and runs the programs in this repository with QB64 Phoenix Edition.
#
#   make run       build and start Math Tutor (installs QB64 first if needed)
#   make build     compile Math Tutor without starting it
#   make qb64      download and build QB64 in .qb64/
#   make clean     remove compiled programs and their saved settings
#   make mrproper  make clean, and remove QB64 too
#
# To use another copy of QB64: make run QB64=/path/to/qb64pe/qb64pe

# Releases from 4.8.0 on need a newer C++ library than Apple clang 16 has.
QB64_VERSION := 4.6.0
QB64_SHA256  := d1799d4e64ed5f88d988ea087681b708d52afbd774944bddf23249e2999b6b14
QB64_URL     := https://github.com/QB64-Phoenix-Edition/QB64pe/releases/download/v$(QB64_VERSION)/qb64pe_osx-$(QB64_VERSION).tar.gz
QB64_DIR     := $(CURDIR)/.qb64
QB64_LOCAL   := $(QB64_DIR)/qb64pe/qb64pe
QB64         := $(QB64_LOCAL)

BUILD := $(CURDIR)/build
TUTOR := $(BUILD)/math_tutor

.PHONY: build run qb64 clean mrproper

build: $(TUTOR)/mathtut $(TUTOR)/MATHTUT.DAT

# The program reads and saves MATHTUT.DAT in its own directory.
run: qb64 build
	$(TUTOR)/mathtut

qb64: $(QB64)

$(QB64_LOCAL):
	rm -rf "$(QB64_DIR)"
	mkdir -p "$(QB64_DIR)"
	curl -fL -o "$(QB64_DIR)/qb64pe.tar.gz" "$(QB64_URL)"
	echo "$(QB64_SHA256)  $(QB64_DIR)/qb64pe.tar.gz" | shasum -a 256 -c -
	tar xzf "$(QB64_DIR)/qb64pe.tar.gz" -C "$(QB64_DIR)"
	rm "$(QB64_DIR)/qb64pe.tar.gz"
	$(MAKE) -C "$(QB64_DIR)/qb64pe" OS=osx BUILD_QB64=y -j4

$(TUTOR)/mathtut: math_tutor/MATHTUT.BAS $(QB64)
	mkdir -p "$(TUTOR)"
	"$(QB64)" -x "$(CURDIR)/$<" -o "$@"

# Copied only when absent, so that settings saved in the program are kept.
$(TUTOR)/MATHTUT.DAT:
	mkdir -p "$(TUTOR)"
	cp math_tutor/MATHTUT.DAT "$@"

clean:
	rm -rf "$(BUILD)"

mrproper: clean
	rm -rf "$(QB64_DIR)"
