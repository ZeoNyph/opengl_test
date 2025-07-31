#define GL_GLEXT_PROTOTYPES
#ifndef SHADER_OGL
#define SHADER_OGL

#include <string>
#include <GL/gl.h>
#include <fstream>
#include <sstream>
#include <iostream>

class Shader{
    public:
        unsigned int ID;
        Shader(const char* vertexShaderPath, const char* fragmentShaderPath);

        void activate();
        void setBool(const std::string &name, bool value) const;  
        void setInt(const std::string &name, int value) const;   
        void setFloat(const std::string &name, float value) const;
    
    private:
        void checkCompileErrors(unsigned int shader, std::string type); 
};
#endif