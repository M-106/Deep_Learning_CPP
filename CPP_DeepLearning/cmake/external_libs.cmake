
# ------------
# > LibTorch <
# ------------
# Add LibTorch to CMAKE_PREFIX_PATH
list(APPEND CMAKE_PREFIX_PATH "/usr/local/libtorch")
find_package(Torch REQUIRED)



# ----------------
# > ONNX Runtime <
# ----------------
find_path(ONNXRUNTIME_INCLUDE_DIR onnxruntime_cxx_api.h PATHS /usr/local/include REQUIRED)
find_library(ONNXRUNTIME_LIB onnxruntime PATHS /usr/local/lib REQUIRED)

if(NOT TARGET onnxruntime)
    add_library(onnxruntime UNKNOWN IMPORTED)
    set_target_properties(onnxruntime PROPERTIES
        IMPORTED_LOCATION "${ONNXRUNTIME_LIB}"
        INTERFACE_INCLUDE_DIRECTORIES "${ONNXRUNTIME_INCLUDE_DIR}"
    )
endif()



# --------------------
# > TensorFlow C API <
# --------------------
find_path(TENSORFLOW_INCLUDE_DIR tensorflow/c/c_api.h PATHS /usr/local/include REQUIRED)
find_library(TENSORFLOW_LIB tensorflow PATHS /usr/local/lib REQUIRED)

if(NOT TARGET tensorflow)
    add_library(tensorflow UNKNOWN IMPORTED)
    set_target_properties(tensorflow PROPERTIES
        IMPORTED_LOCATION "${TENSORFLOW_LIB}"
        INTERFACE_INCLUDE_DIRECTORIES "${TENSORFLOW_INCLUDE_DIR}"
    )
endif()















