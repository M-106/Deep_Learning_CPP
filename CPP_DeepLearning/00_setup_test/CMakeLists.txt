# Subproject: setup_test

add_executable(setup_test
    "setup_test.cpp"
    "setup_test.h"
)

# Target-specific C++ standard
target_compile_features(setup_test PRIVATE cxx_std_20)

# Link Torch (LibTorch + Tensorflow)
target_include_directories(setup_test PRIVATE 
    "${TENSORFLOW_DIR}/include"
    "${ONNX_DIR}/include"
)
target_link_libraries(setup_test PRIVATE 
    ${TORCH_LIBRARIES}
    "${TENSORFLOW_DIR}/lib/tensorflow.lib"
    "${ONNX_DIR}/lib/onnxruntime.lib"
)

# Copy LibTorch DLLs post-build (Ninja-safe without regex '$')
if(MSVC)
    add_custom_command(TARGET setup_test POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        "${TORCH_INSTALL_PREFIX}/lib"
        "$<TARGET_FILE_DIR:setup_test>"
    )
    add_custom_command(TARGET setup_test POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${TENSORFLOW_DIR}/lib/tensorflow.dll"
        "$<TARGET_FILE_DIR:setup_test>"
    )
    # if(EXISTS "${CUDA11_DLL_DIR}/bin")
    #    add_custom_command(TARGET setup_test POST_BUILD
    #        COMMAND ${CMAKE_COMMAND} -E copy_directory
    #        "${CUDA11_DLL_DIR}/bin"
    #        "$<TARGET_FILE_DIR:setup_test>"
    #    )
    # endif()
    add_custom_command(TARGET setup_test POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${ONNX_DIR}/lib/onnxruntime.dll"
        "$<TARGET_FILE_DIR:setup_test>"
    )
endif()



