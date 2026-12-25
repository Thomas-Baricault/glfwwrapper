set(NAME "glfwwrapper")
set(VERSION "1.0.0")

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
