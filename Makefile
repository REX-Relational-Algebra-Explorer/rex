CFLAGS = -std=c++20 -Wall -Wextra -pedantic
CPP = g++
LD_FLAGS = $(CFLAGS)
LD = $(CPP)

# Directories:
CPP_DIR := ra-engine

CPP_IN_FILES = $(shell find $(CPP_DIR)/ -type f -iname '*.cpp')
OBJS = $(CPP_IN_FILES:.cpp=.o)

.PHONY: all web build clean

all: build
web:
	bash scripts/build_wasm.sh
build: $(OBJS)
	$(LD) $(OBJS) $(LD_FLAGS) -g -o cppdb
%.o: %.cpp
	$(CPP) $(CFLAGS) -c $< -g -o $@
clean:
	rm -f $(OBJS) cppdb
