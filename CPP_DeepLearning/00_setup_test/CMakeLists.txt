# Subproject: setup_test

add_executable(setup_test
    "setup_test.cpp"
    "setup_test.h"
)


target_include_directories(setup_test PRIVATE 
    ${TORCH_INCLUDE_DIRS}
    ${PROTOBUF_INCLUDE_DIRS}
    ${TENSORFLOW_INCLUDE_DIR}
    /usr/local/include
)

target_link_libraries(setup_test PRIVATE 
    ${TORCH_LIBRARIES}
    tensorflow
    onnxruntime
    ${Protobuf_LIBRARIES}
)

set_property(TARGET setup_test PROPERTY CXX_STANDARD 17)


