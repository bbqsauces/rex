WEB_FLAGS = -sEXIT_RUNTIME=0 -sSTACK_SIZE=8MB -sWASM=1 -sMODULARIZE=1 -sEXPORT_ES6=1 -sENVIRONMENT=web,worker -sEXPORTED_RUNTIME_METHODS=ccall,cwrap -sEXPORTED_FUNCTIONS=_main,_bridge_addTable,_bridge_run_query,_bridge_get_result
CFLAGS = -std=c++20 -Wall -Wextra -pedantic
CPP = g++
WEB_CPP = em++
LD_FLAGS = $(CFLAGS)
LD = $(CPP)
WEB_LD = $(WEB_CPP)

CPP_IN_FILES = $(shell find cpp-src/ -type f -iname '*.cpp')
OBJS = $(CPP_IN_FILES:.cpp=.o)
WEB_OBJS = $(CPP_IN_FILES:.cpp=.web_o)

all: build
web: $(WEB_OBJS)
	$(WEB_LD) $(WEB_OBJS) $(WEB_FLAGS) $(LD_FLAGS) -o rex.js
	mkdir -p app/src/wasm/
	mv rex.js app/src/wasm/
	mv rex.wasm app/src/wasm/
build: $(OBJS)
	$(LD) $(OBJS) $(LD_FLAGS) -g -o cppdb
%.o: %.cpp
	$(CPP) $(CFLAGS) -c $< -g -o $@
%.web_o: %.cpp
	$(WEB_CPP) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(WEB_OBJS) cppdb
