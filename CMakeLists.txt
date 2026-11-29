cmake_minimum_required(VERSION 3.25)

project(NovaEngine LANGUAGES CXX OBJCXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_OBJCXX_STANDARD 20)
set(CMAKE_OBJCXX_STANDARD_REQUIRED ON)

add_executable(NovaEngine
    Sandbox/main.mm
    Engine/Core/NovaApplication.mm
    Engine/Renderer/Metal/NovaRenderer.mm
)

target_link_libraries(NovaEngine
    "-framework Cocoa"
    "-framework Metal"
    "-framework MetalKit"
)

target_compile_options(NovaEngine PRIVATE
    $<$<COMPILE_LANGUAGE:CXX>:-Wall -Wextra>
    $<$<COMPILE_LANGUAGE:OBJCXX>:-Wall -Wextra>
)