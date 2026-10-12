# 0. System Baseline
# CPU-Base Image
#     -> Get versions: https://hub.docker.com/_/ubuntu/tags
FROM ubuntu:26.04
# 22.04, 24.04, 26.04

# Prevent interactive prompts during apt installation
ENV DEBIAN_FRONTEND=noninteractive


# 1. System packages, compilers, build tools, and utilities
RUN apt-get update && apt-get install -y \
    build-essential \
    clang \
    cmake \
    ninja-build \
    gdb \
    gcc \
    g++ \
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
    gpg \
    && rm -rf /var/lib/apt/lists/*

    # Install modern CMake (>= 3.28) from Kitware official apt repo
RUN wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc 2>/dev/null | gpg --dearmor -o /etc/apt/trusted.gpg.d/kitware.gpg && \
    echo 'deb [signed-by=/etc/apt/trusted.gpg.d/kitware.gpg] https://apt.kitware.com/ubuntu/ jammy main' | tee /etc/apt/sources.list.d/kitware.list && \
    apt-get update && apt-get install -y cmake && \
    rm -rf /var/lib/apt/lists/*

# 2. Install LibTorch (PyTorch C++ API - CPU Version)
# Download pre-built C++ zip package and extract to /usr/local
RUN wget -q https://download.pytorch.org/libtorch/cpu/libtorch-shared-with-deps-2.14.1%2Bcpu.zip -O libtorch.zip && \
    unzip -q libtorch.zip -d /usr/local/ && \
    rm libtorch.zip


# 3. Install ONNX C++ Library
# Build and install ONNX C++ static/shared libraries directly using CMake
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
# # Install ONNX Runtime C++ API
RUN wget -q https://github.com/microsoft/onnxruntime/releases/download/v1.31.0/onnxruntime-linux-x64-1.31.0.tgz && \
    tar -xzf onnxruntime-linux-x64-1.31.0.tgz -C /usr/local --strip-components=1 && \
    rm onnxruntime-linux-x64-1.31.0.tgz


# 4. Install TensorFlow C API / C++ Library
# (Official TensorFlow C API (Standard for C/C++ inference))
RUN curl -sSL https://storage.googleapis.com/tensorflow/versions/2.18.0/libtensorflow-cpu-linux-x86_64.tar.gz | tar -C /usr/local -xz


# Refresh dynamic linker cache for installed C++ libraries
RUN ldconfig










