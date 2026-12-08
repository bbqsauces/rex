#include <emscripten/bind.h>
#include <string>
#include <sstream>
#include <vector>
#include <cstdint>
#include "db.h"
#include "engine.h"
#include "lexer.h"
#include "parser.h"

/* 
TODO:
1. Figure out where the files are supposed to go
2. Find out what functions I need for the bridge
   -create, delete table
   - execute query

3. in JS, work on turning a talbe into a string
    - use \ to escape all of the commas if a value has a comma in it

    ["abc", 123, "a\, b"] \n [] 

*/
// em++ bridge.cpp ../cpp-src/*.cpp --bind -sMODULARIZE=1 -I../cpp-src -O3 -o module.js


// big string with all the data on it
// big string gets deleted, refreshed, and resent every single time
// pull the file from memory

std::array<uint8_t,4096> outputbuffer{};
using namespace emscripten;

void createTable(std::string& input){
    // TODO: Create Table Logic
    
};


/*
{   
    columns: [col1, col2, col3],
    name: "name",
    rows:
    [
        {col1: val, col2: val, col3: val},
        {col1: val, col2: val, col3: val}
    ]
    data1, data2, data3
    data4, data5, data6
}
*/

EMSCRIPTEN_BINDINGS(backend_bridge){
    class_<Table>("Table")
        .constructor<std::string>()
        .function("addCol", &Table::addCol)
        .function("addRow", &Table::addRow);

}   