set(NAME "glfwwrapper")
set(VERSION "1.0.0")

set(BUILD_STATIC ON)
set(BUILD_SHARED ON)
set(BUILD_PYTHON ON)

set(PREFIX "tbaricault_")
set(NAMESPACE "tbaricault::")

set(STATIC_SUFFIX)
set(SHARED_SUFFIX "_shared")
set(PYTHON_SUFFIX "_python")

set(PACKAGES
    GLEW
    glfw3
    OpenGL
    tbaricault_images
    tbaricault_math
)

set(DEPENDENCIES
    GLEW::GLEW
    glfw
    OpenGL::GL
    tbaricault::images
    tbaricault::math
)

set(SRC
    Clipboard
    Cursor
    events
    Keyboard
    Monitor
    Runtime
    Time
    Window
)
