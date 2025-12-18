cmake_minimum_required(VERSION 3.15)
project(RamsProject)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Main executable
add_executable(main
    src/main.cpp
    src/Prototype.cpp
    src/Simulator.cpp
    src/Competition.cpp
)

target_include_directories(main PRIVATE src)

# Optional: copy capitals.txt to build directory
configure_file(capitals.txt capitals.txt COPYONLY)
