# Compiler and tool settings
CC = gcc
EMCC = emcc
NODE = node

# Directories (relative to current src/ directory)
DIST_DIR := ../dist
FATFS_DIR := ../fatfs/source

# Input files (in current directory)
CONST_SRC := gen_constants.c
BINDING_SRC := binding.c
FATFS_SRCS := $(FATFS_DIR)/ff.c $(FATFS_DIR)/ffunicode.c
POST_JS := post.js
EXTERN_PRE_JS := extern-pre.js

# Output files
CONSTANTS := constants.js
TARGET := $(DIST_DIR)/fatfs.js
WASM := $(DIST_DIR)/fatfs.wasm

# FATFS includes
CFLAGS := -I$(FATFS_DIR) -Wall -Wextra

# Emscripten flags
EMFLAGS = \
	-s MODULARIZE=1 \
	-s ALLOW_MEMORY_GROWTH=1 \
	-s TOTAL_STACK=8192 \
	-s INITIAL_MEMORY=1048576 \
	-s MALLOC=emmalloc \
	-s EXPORT_NAME="createFatFs" \
	-s EXPORTED_RUNTIME_METHODS=getValue,setValue,stackAlloc,stackSave,stackRestore,ccall,cwrap \
	-s EXPORTED_FUNCTIONS=_malloc,_free \
	-s EXPORT_ES6=0 \
	-s WASM_ASYNC_COMPILATION=1

# Phony targets
.PHONY: all clean help

# Default build
all: $(TARGET)

# Generate constants.js from gen_constants.c (using native gcc)
$(CONSTANTS): $(CONST_SRC) $(FATFS_DIR)/ff.h $(FATFS_DIR)/ffconf.h
	@echo "Generating constants..."
	$(CC) $(CFLAGS) $(CONST_SRC) -o gen_constants
	./gen_constants > $(CONSTANTS)
	rm -f gen_constants

# Compile main FatFs binding with Emscripten
$(TARGET): $(BINDING_SRC) $(FATFS_SRCS) $(CONSTANTS) $(POST_JS) | $(DIST_DIR)
	@echo "Compiling FatFs with Emscripten..."
	$(EMCC) -O2 -I$(FATFS_DIR) $(EMFLAGS) \
		--extern-pre-js=$(EXTERN_PRE_JS) \
		--post-js=$(POST_JS) \
		--extern-post-js=$(CONSTANTS) \
		-o $(TARGET) $(BINDING_SRC) $(FATFS_SRCS)
	@echo "Build complete: $(TARGET)"

# Ensure dist directory exists
$(DIST_DIR):
	mkdir -p $(DIST_DIR)

# Clean up build artifacts (but NOT source files!)
clean:
	rm -f $(CONSTANTS) gen_constants $(TARGET) $(WASM)
	rm -f *.cjs *.wasm

# Help
help:
	@echo "Available targets:"
	@echo "  all   - Build everything (default)"
	@echo "  clean - Remove all build artifacts"
	@echo "  help  - Show this help message"
	@echo ""
	@echo "Outputs:"
	@echo "  $(TARGET)"
	@echo "  $(WASM)"
	@echo "  $(CONSTANTS)"
