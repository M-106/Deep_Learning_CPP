# Root CMakeLists.txt for the C++ Deep Learning workspace
cmake_minimum_required(VERSION 3.21)

# Enable MSVC Hot Reload policy early if supported
if(POLICY CMP0141)
  cmake_policy(SET CMP0141 NEW)
endif()

# Global C++ standard requirements
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# # Include vcpkg setup before project()
# include("${CMAKE_SOURCE_DIR}/external.cmake")

project("CPP_DeepLearning" CXX)

enable_language(CUDA)

# Configure MSVC Hot Reload options after project initialization
if(MSVC AND POLICY CMP0141)
  set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT 
      "$<IF:$<AND:$<C_COMPILER_ID:MSVC>,$<CXX_COMPILER_ID:MSVC>>,$<$<CONFIG:Debug,RelWithDebInfo>:EditAndContinue>,$<$<CONFIG:Debug,RelWithDebInfo>:ProgramDatabase>>")
endif()

# Set path to local pre-compiled LibTorch
set(LIBTORCH_DIR "F:/CPP_LIBS/libtorch" CACHE PATH "Path to pre-built LibTorch root directory")
if(EXISTS "${LIBTORCH_DIR}")
  list(APPEND CMAKE_PREFIX_PATH "${LIBTORCH_DIR}")
else()
  message(WARNING "LibTorch directory not found at: ${LIBTORCH_DIR}. Please set LIBTORCH_DIR correctly.")
endif()

# Path to local pre-compiled TensorFlow C-API
set(TENSORFLOW_DIR "F:/CPP_LIBS/tensorflow" CACHE PATH "Path to TensorFlow C-API root directory")
if(EXISTS "${TENSORFLOW_DIR}")
  list(APPEND CMAKE_PREFIX_PATH "${TENSORFLOW_DIR}")
else()
  message(WARNING "TensorFlow directory not found at: ${TENSORFLOW_DIR}. Please set TENSORFLOW_DIR correctly.")
endif()

# Add CUDA 11
set(CUDA11_DLL_DIR "C:/Program Files/NVIDIA GPU Computing Toolkit/CUDA/v11.8" CACHE PATH "Path to CUDA 11 runtime DLLs")

# Path to local pre-compiled ONNX
set(ONNX_DIR "F:/CPP_LIBS/onnxruntime-win-x64-gpu_cuda13-1.29.0" CACHE PATH "Path to ONNX root directory")
if(EXISTS "${ONNX_DIR}")
  list(APPEND CMAKE_PREFIX_PATH "${ONNX_DIR}")
else()
  message(WARNING "ONNX directory not found at: ${ONNX_DIR}. Please set ONNX_DIR correctly.")
endif()


# Find LibTorch package
find_package(Torch REQUIRED)

# Include subprojects
add_subdirectory("00_setup_test")
# add_subdirectory("01_first_nn")


