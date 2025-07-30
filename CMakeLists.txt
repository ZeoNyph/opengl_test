cmake_minimum_required(VERSION 3.10)
set(CMAKE_CXX_STANDARD_REQUIRED 17)
project(ogl)

# In your main CMakeLists.txt
if(EXISTS "${CMAKE_SOURCE_DIR}/.git") # Check if it's a Git repository
    execute_process(COMMAND git submodule update --init --recursive
                    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
                    RESULT_VARIABLE GIT_SUBMODULE_UPDATE_RESULT
                    OUTPUT_QUIET ERROR_QUIET)
    if(NOT "${GIT_SUBMODULE_UPDATE_RESULT}" EQUAL "0")
        message(WARNING "Failed to update git submodules.")
    endif()
endif()

add_subdirectory(external/glfw)
add_executable(ogl src/main.cpp)
target_include_directories(ogl PUBLIC external/glfw)
find_package(OpenGL REQUIRED)
target_link_libraries(ogl PUBLIC glfw OpenGL)