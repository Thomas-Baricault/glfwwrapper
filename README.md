# tbaricault::glfwwrapper

[![License: MIT](https://img.shields.io/badge/license-MIT-green?style=for-the-badge&logo=opensourceinitiative&logoColor=white)](LICENSE)
![C++23](https://img.shields.io/badge/C%2B%2B-23-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![CMake](https://img.shields.io/badge/CMake-3.20%2B-064F8C?style=for-the-badge&logo=cmake&logoColor=white)

## Description

This is a C++23 wrapper library around GLFW. It's provides wrappers classes to manipulate windows, monitors, and devices.

## Table of Contents

- [Description](#description)
- [Features](#features)
- [Requirements](#requirements)
- [Usage](#usage)
    - [Download and install](#download-and-install)
    - [Uninstall](#uninstall)
    - [Add to your project](#add-to-your-project)
        - [Statically](#statically)
        - [Dynamically](#dynamically)
    - [Include](#include)
    - [Environment](#environment)
- [Documentation](#documentation)
- [Examples](#examples)
    - [Simple window](#simple-window)
- [Roadmap](#roadmap)
- [License](#license)

## Features

- Window wrapper class
- Monitor wrapper class
- Clipboard class
- Device utilities

## Requirements

- C++23 or later
- CMake 3.20 or later
- [nigels-com/glew](https://github.com/nigels-com/glew)
- [glfw/glfw](https://github.com/glfw/glfw)
- [Thomas-Baricault/images](https://github.com/Thomas-Baricault/images)
- [Thomas-Baricault/math](https://github.com/Thomas-Baricault/math)

## Usage

### Download and install

```bash
git clone https://github.com/Thomas-Baricault/glfwwrapper.git
cd glfwwrapper
make install
```

### Uninstall

```bash
make uninstall
```

### Add to your project

#### Statically

```cmake
find_package(tbaricault_glfwwrapper REQUIRED)

target_link_libraries(
    my_target
    PRIVATE
        tbaricault::glfwwrapper
)
```

#### Dynamically

```cmake
find_package(tbaricault_glfwwrapper REQUIRED)

target_link_libraries(
    my_target
    PRIVATE
        tbaricault::glfwwrapper_shared
)
```

### Include

```cpp
#include <tbaricault/glfwwrapper.hpp>
```

### Environment

If you have a custom C++ installation, you can specify where you want the library to be installed using the `INSTALL_PREFIX` variable.

Example on Windows with MSYS2/MinGW64:

```bash
make install INSTALL_PREFIX="C:/msys64/mingw64"
```

You can also use the classic `CMake` method:

```bash
cmake -S . -B build -DCMAKE_INSTALL_PREFIX="C:/msys64/mingw64"
cmake --build build --parallel
cmake --install build
```

## Documentation

Read the complete documentation at [https://docs.thomas-baricault.fr/glfwwrapper](https://docs.thomas-baricault.fr/glfwwrapper).

## Examples

### Simple window

```cpp
#include <tbaricault/glfwwrapper.hpp>


class Window
    : public tbaricault::glfwwrapper::Window
{

    public:

        using tbaricault::glfwwrapper::Window::Window;


        virtual bool _render() override
        {
            tbaricault::glfwwrapper::Window::_render();

            glBegin(GL_TRIANGLES);
            glColor4f(1, 0, 0, 1);
            glVertex2f(0, 0.75);
            glColor4f(0, 1, 0, 1);
            glVertex2f(0.75, -0.75);
            glColor4f(0, 0, 1, 1);
            glVertex2f(-0.75, -0.75);
            glEnd();

            return true;
        }

};


int main()
{
    if (tbaricault::glfwwrapper::Runtime _{})
    {
        Window w("Test");
        while (w)
        {
            tbaricault::glfwwrapper::events::poll();
            w.update();
        }
    }

    return 0;
}
```

Output:

![Preview](.github/images/window.jpg)

## Roadmap

- Thread safety
- Joystick

## License

This project is licensed under the MIT License.

See [LICENSE](LICENSE) for details.
