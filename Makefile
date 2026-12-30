WEB_FLAGS = -sEXIT_RUNTIME=0 -sSTACK_SIZE=8MB -sWASM=1 -sMODULARIZE=1 -sEXPORT_ES6=1 -sENVIRONMENT=web,worker -sEXPORTED_RUNTIME_METHODS=ccall,cwrap -sEXPORTED_FUNCTIONS=_main,_bridge_addTable,_bridge_run_query,_bridge_get_result
CFLAGS = -std=c++20 -Wall -Wextra -pedantic
CPP = g++
WEB_CPP = em++
LD_FLAGS = $(CFLAGS)
LD = $(CPP)
WEB_LD = $(WEB_CPP)

# Directories:
CPP_DIR := ra-engine
WEB_DIR := website
OUT_DIR := $(WEB_DIR)/src/wasm

# create the directory if it doesn't exist yet
$(shell mkdir -p $(OUT_DIR))

CPP_IN_FILES = $(shell find $(CPP_DIR)/ -type f -iname '*.cpp')
OBJS = $(CPP_IN_FILES:.cpp=.o)
WEB_OBJS = $(CPP_IN_FILES:.cpp=.web_o)

all: build
web: $(WEB_OBJS)
	$(WEB_LD) $(WEB_OBJS) $(WEB_FLAGS) $(LD_FLAGS) -o $(OUT_DIR)/rex.js
build: $(OBJS)
	$(LD) $(OBJS) $(LD_FLAGS) -g -o cppdb
%.o: %.cpp
	$(CPP) $(CFLAGS) -c $< -g -o $@
%.web_o: %.cpp
	$(WEB_CPP) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(WEB_OBJS) cppdb
