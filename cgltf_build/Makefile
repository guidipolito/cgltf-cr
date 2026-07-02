CC ?= cc
AR ?= ar
CFLAGS ?= -O2
PICFLAGS ?= -fPIC

BUILD_DIR = build

# Detect platform
ifeq ($(OS),Windows_NT)
    STATIC_LIB = cgltf.lib
    SHARED_LIB = cgltf.dll
    SHARED_FLAGS = -shared
else
    UNAME_S := $(shell uname -s)
    ifeq ($(UNAME_S),Darwin)
        STATIC_LIB = libcgltf.a
        SHARED_LIB = libcgltf.dylib
        SHARED_FLAGS = -dynamiclib
    else
        STATIC_LIB = libcgltf.a
        SHARED_LIB = libcgltf.so
        SHARED_FLAGS = -shared
    endif
endif

OBJ = $(BUILD_DIR)/cgltf.o
STATIC_OUT = $(BUILD_DIR)/$(STATIC_LIB)
SHARED_OUT = $(BUILD_DIR)/$(SHARED_LIB)

all: static shared

# Create build dir
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Compile object (for static)
$(OBJ): cgltf.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c cgltf.c -o $(OBJ)

# Compile PIC object (for shared)
$(BUILD_DIR)/cgltf_pic.o: cgltf.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(PICFLAGS) -c cgltf.c -o $(BUILD_DIR)/cgltf_pic.o

# Static library (.a / .lib)
static: $(OBJ)
ifeq ($(OS),Windows_NT)
	$(AR) rcs $(STATIC_OUT) $(OBJ)
else
	$(AR) rcs $(STATIC_OUT) $(OBJ)
endif

# Shared library (.so / .dll / .dylib)
shared: $(BUILD_DIR)/cgltf_pic.o
ifeq ($(OS),Windows_NT)
	$(CC) $(SHARED_FLAGS) -o $(SHARED_OUT) $(BUILD_DIR)/cgltf_pic.o
else
	$(CC) $(SHARED_FLAGS) -o $(SHARED_OUT) $(BUILD_DIR)/cgltf_pic.o
endif

clean:
	rm -rf $(BUILD_DIR)
