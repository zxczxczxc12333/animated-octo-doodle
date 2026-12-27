cmake_minimum_required(VERSION 3.21)
project(NovaDesk VERSION 2.0.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
find_package(Qt6 6.6 REQUIRED COMPONENTS Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.6)
qt_add_executable(NovaDesk src/main.cpp)
qt_add_qml_module(NovaDesk
    URI NovaDesk
    VERSION 1.0
    QML_FILES qml/Main.qml
)
target_link_libraries(NovaDesk PRIVATE Qt6::Quick Qt6::QuickControls2)
set_target_properties(NovaDesk PROPERTIES WIN32_EXECUTABLE TRUE)
