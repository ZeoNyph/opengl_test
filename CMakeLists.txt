cmake_minimum_required(VERSION 3.10)
set(CMAKE_CXX_STANDARD_REQUIRED 17)
project(ogl)

# get git submodules
if(EXISTS "${CMAKE_SOURCE_DIR}/.git") # Check if it's a Git repository
    execute_process(COMMAND git submodule update --init --recursive
                    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
                    RESULT_VARIABLE GIT_SUBMODULE_UPDATE_RESULT
                    OUTPUT_QUIET ERROR_QUIET)
    if(NOT "${GIT_SUBMODULE_UPDATE_RESULT}" EQUAL "0")
        message(WARNING "Failed to update git submodules.")
    endif()
endif()

# get stb_image for image manipulation
if (NOT EXISTS "${CMAKE_SOURCE_DIR}/include/stb_image.h")
    execute_process(COMMAND wget https://raw.githubusercontent.com/nothings/stb/refs/heads/master/stb_image.h
                    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}/include"
                    OUTPUT_QUIET ERROR_QUIET)
endif()

add_subdirectory(external/glfw)
file(COPY "${CMAKE_CURRENT_SOURCE_DIR}/shaders" DESTINATION "${CMAKE_CURRENT_SOURCE_DIR}/build")
add_executable(ogl src/Shader.cpp src/main.cpp )
target_include_directories(ogl PUBLIC external/glfw external/assimp)
set(OpenGL_GL_PREFERENCE GLVND)
find_package(OpenGL REQUIRED)
target_link_libraries(ogl PUBLIC glfw OpenGL)