# 0. System Baseline
# GPU Base Image
#      -> Get versions: https://hub.docker.com/r/nvidia/cuda/tags
FROM nvidia/cuda:12.9.2-cudnn-devel-ubuntu24.04
# 12.1.1-devel-ubuntu22.04, 12.9.2-cudnn-devel-ubuntu24.04, 13.4.2-cudnn-devel-ubuntu24.04, nvidia/cuda:13.4.2-cudnn-devel-ubuntu26.04

# Prevent interactive prompts during apt installation
ENV DEBIAN_FRONTEND=noninteractive


# 1. System packages, compilers, build tools, cuDNN, and utilities
RUN apt-get update && apt-get install -y \
    build-essential \
    clang \
    ninja-build \
    gdb \
    # gcc \
    # g++ \
    gcc-12 \
    g++-12 \
    clang-tidy \
    libgtest-dev \
    libbenchmark-dev \
    git \
    wget \
    unzip \
    curl \
    ca-certificates \
    libprotobuf-dev \
    protobuf-compiler \
    # libcudnn8 \
    # libcudnn8-dev \
    gpg \
    && rm -rf /var/lib/apt/lists/*

# Set GCC 12 as standard compiler for CMake and the system
ENV CC=gcc-12
ENV CXX=g++-12

# Install modern CMake (>= 3.28) from Kitware official apt repo
#    Hint: modern Ubuntu versions can also use: `apt-get install cmake`
RUN wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc 2>/dev/null | gpg --dearmor -o /etc/apt/trusted.gpg.d/kitware.gpg && \
    # echo 'deb [signed-by=/etc/apt/trusted.gpg.d/kitware.gpg] https://apt.kitware.com/ubuntu/ jammy main' | tee /etc/apt/sources.list.d/kitware.list && \
    echo 'deb [signed-by=/etc/apt/trusted.gpg.d/kitware.gpg] https://apt.kitware.com/ubuntu/ noble main' | tee /etc/apt/sources.list.d/kitware.list && \
    apt-get update && apt-get install -y cmake && \
    rm -rf /var/lib/apt/lists/*

# Set CUDA environment variables so CMake finds nvcc automatically
ENV CUDA_HOME=/usr/local/cuda
ENV PATH=${CUDA_HOME}/bin:${PATH}
ENV LD_LIBRARY_PATH=${CUDA_HOME}/lib64:${LD_LIBRARY_PATH}


# 2. Install LibTorch (PyTorch C++ API - GPU CUDA 12.6 Version)
#      -> Get versions here: https://pytorch.org/get-started/locally/
RUN wget -q https://download.pytorch.org/libtorch/cu124/libtorch-cxx11-abi-shared-with-deps-2.5.1%2Bcu124.zip -O libtorch.zip && \
    unzip -q libtorch.zip -d /usr/local/ && \
    rm libtorch.zip


# 3. Install ONNX C++ Library (via Python/pip build to correctly generate Protobuf headers)
# RUN git clone --recursive https://github.com/onnx/onnx.git /tmp/onnx && \
#     cd /tmp/onnx && \
#     cmake -B build -S . \
#         -DCMAKE_BUILD_TYPE=Release \
#         -DONNX_USE_LITE_PROTO=OFF \
#         -DONNX_ML=1 \
#         -DBUILD_SHARED_LIBS=OFF \
#         -DONNX_NAMESPACE=onnx && \
#     cmake --build build --target install -j$(nproc) && \
#     rm -rf /tmp/onnx

# RUN apt-get update && apt-get install -y python3-pip python3-dev && rm -rf /var/lib/apt/lists/*

# RUN git clone --recursive https://github.com/onnx/onnx.git /tmp/onnx && \
#     cd /tmp/onnx && \
#     git submodule update --init --recursive && \
#     pip install --no-build-isolation . && \
#     mkdir -p /usr/local/include/onnx && \
#     find .setuptools-cmake-build -name "*.pb.h" -exec cp {} /usr/local/include/onnx/ \; || \
#     find build -name "*.pb.h" -exec cp {} /usr/local/include/onnx/ \; || true && \
#     rm -rf /tmp/onnx

# Install ONNX Runtime C++ API (GPU Version for CUDA 12)
#      -> Get versions here: https://github.com/microsoft/onnxruntime/releases/
RUN wget -q https://github.com/microsoft/onnxruntime/releases/download/v1.31.0/onnxruntime-linux-x64-gpu_cuda12-1.31.0.tgz && \
    tar -xzf onnxruntime-linux-x64-gpu_cuda12-1.31.0.tgz -C /usr/local --strip-components=1 && \
    rm onnxruntime-linux-x64-gpu_cuda12-1.31.0.tgz


# 4. Install TensorFlow C API (GPU Version for Linux x86_64)
#      -> Get versions here: https://www.tensorflow.org/install/lang_c
RUN curl -sSL https://storage.googleapis.com/tensorflow/versions/2.18.0/libtensorflow-gpu-linux-x86_64.tar.gz | tar -C /usr/local -xz

# Refresh dynamic linker cache for installed C++ libraries
RUN ldconfig










