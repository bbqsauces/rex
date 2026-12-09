#!/bin/bash

# exits if something fails
set -e

echo "building app"

# moving into the node directory to build dist
cd app

echo "installing node dependencies"
npm ci

# moving to root to build wasm module
cd ..

# build wasm module
echo "building wasm module"
em++ cpp-src/*.cpp -o rex.js -sEXIT_RUNTIME=0 -sSTACK_SIZE=8MB -sWASM=1 -sMODULARIZE=1 -sEXPORT_ES6=1 -sENVIRONMENT=web,worker -sEXPORTED_RUNTIME_METHODS=ccall,cwrap -sEXPORTED_FUNCTIONS=_main,_bridge_addTable,_bridge_run_query,_bridge_get_result -std=c++20 -Wall -Wextra -pedantic

# move it to /app/dist
echo "moving wasm module to /app/dist"
mkdir -p app/src/wasm/
mv rex.js app/src/wasm/
mv rex.wasm app/src/wasm/

# move to /app to build frontend
cd app

# build the frontend
echo "building the react frontend"
npm run build

# all done
echo "build finished"