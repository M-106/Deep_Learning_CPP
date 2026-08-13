# Subproject: 01_first_nn

add_executable(01_first_nn
    "01_first_nn.cpp"
    "01_first_nn.h"
)

# Target-specific C++ standard
target_compile_features(01_first_nn PRIVATE cxx_std_20)

# Link Torch (LibTorch + Tensorflow)
target_include_directories(01_first_nn PRIVATE 
    "${TENSORFLOW_DIR}/include"
    "${ONNX_DIR}/include"
)
target_link_libraries(01_first_nn PRIVATE 
    ${TORCH_LIBRARIES}
    "${TENSORFLOW_DIR}/lib/tensorflow.lib"
    "${ONNX_DIR}/lib/onnxruntime.lib"
)

# Copy LibTorch DLLs post-build (Ninja-safe without regex '$')
if(MSVC)
    add_custom_command(TARGET 01_first_nn POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${TORCH_INSTALL_PREFIX}/lib"
        "$<TARGET_FILE_DIR:01_first_nn>"
    )
    add_custom_command(TARGET setup_test POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${TENSORFLOW_DIR}/lib/tensorflow.dll"
        "$<TARGET_FILE_DIR:setup_test>"
    )
    if(EXISTS "${CUDA11_DLL_DIR}/bin")
        add_custom_command(TARGET setup_test POST_BUILD
            COMMAND ${CMAKE_COMMAND} -E copy_directory
            "${CUDA11_DLL_DIR}/bin"
            "$<TARGET_FILE_DIR:setup_test>"
        )
    endif()
    add_custom_command(TARGET setup_test POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${ONNX_DIR}/lib/onnxruntime.dll"
        "$<TARGET_FILE_DIR:setup_test>"
    )
endif()



