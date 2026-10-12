# Root CMakeLists.txt for the C++ Deep Learning workspace
cmake_minimum_required(VERSION 3.21)

# Global C++ standard requirements
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

project("CPP_DeepLearning" CXX)

# --- for GPU usage ---
# Workaround for missing nvToolsExt in CUDA 12.9+
if(NOT TARGET CUDA::nvToolsExt)
    add_library(CUDA::nvToolsExt INTERFACE IMPORTED)
endif()

# Enable CUDA before finding Torch if compiling native .cu files
enable_language(CUDA)

# Pass CUDA architectures if building for a specific GPU family (e.g., Ampere / RTX 30xx/40xx)
set(CMAKE_CUDA_ARCHITECTURES 80 86 89 90)
# ---               ---

include(${CMAKE_SOURCE_DIR}/cmake/external_libs.cmake)

# Include subprojects
add_subdirectory("00_setup_test")
# add_subdirectory("01_first_nn")


