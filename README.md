# Deep Learning CPP

Repo to learn Deep Learning with C++.


> Reference Repo: https://github.com/M-106/ONLY_FORK_Deep-Learning-with-C- from the book 'Deep Learning with C++'.


<br><br>


---
### Setup & Installation

Programming neural networks is difficult on windows due to bad support from libraries like TensorFlow. Because of that we used Google Colab environment (if you have a linux machine, you can also use your local machine, but might have to search for yourself how to install c++ and the needed libraries).

Env setup:
1. Open the website 
(TO BE CONTINUED)

<!--
I use Visual Studio Code with MSYS2 (UCRT64) + CMAKE + Ninja + vcpkg on Windows 11.
-->


<br><br>

Following there is an alternative way under Windows via Docker:

1. Install Docker-Desktop
2. Start Docker-Desktop and open there the bash
3. Install the Docker-Image
    ```bash
    cd F:\src\Deep_Learning_CPP

    docker build --no-cache -f GPU.Dockerfile -t cpp-dev .
    ```
4. Run Container:
    ```
    cd F:\src\Deep_Learning_CPP

    # CPU
    docker run -it --rm -v .:/workspace -w /workspace/CPP_DeepLearning cpp-dev bash

    # GPU
    docker run -it --rm --gpus all -v .:/workspace -w /workspace/CPP_DeepLearning cpp-dev bash
    ```
5. Compile your Code
    ```bash
    # 0. Make and Clear CMake cache & compilation
    mkdir -p build
    rm -rf build
    mkdir -p build

    # 2. Configure project with CMake (Ninja generator is fast, or use default Unix Makefiles)
    cmake -G Ninja .

    # 3. Compile the targets
    cmake --build build -j$(nproc)
    ```
6. Run executable (one example)
    ```bash
    ./00_setup_test/setup_test
    ```


Or everything in one line:
```bash
docker run --rm --gpus all -v "${PWD}:/workspace" -w /workspace/CPP_DeepLearning cpp-dev bash -c "mkdir -p build && rm -rf build && mkdir -p build && cmake -B build -S . -G Ninja && cmake --build build && ./build/00_setup_test/setup_test"
```

<br><br>

> Cleaning you docker installation (be careful if you have also other projects): `docker system prune -a`


<!--
${PWD} or .
-->


> Hint: Now you can also open VSCode and there you can open your container with navigating to the container section in VSCode and then clicking on the running container -> something like "Attaching/open in VSCode Window" and then opening the workspace folder. BUT when mounting the workdir as shown, you can also just open VSCode or any other editor and change the files, they will also changed in docker.<br>Connecting docker with VSCode does have the benefit, that you can use C++ compiling and running/debugging features from VSCode.



> Requirements:
> - Docker Desktop must be configured on WSL2-Backends (which is the standard).
> - NVIDIA-Graphicsdriver must be installed (CUDA driver are not needed)

<!--
1. Install Visual Studio
2. Create new project + Choose "CMake Project" + naviagte to a created top-project-folder
3. For every sub-project: add a add_subdirectory()
4. Download Libtorch
    1. Got to https://pytorch.org/get-started/locally/
    2. Click on "C++/Java"
    3. Click on the link, which downloads a zip-file
    4. Extract the zip-file into a folder (maybe new CPP_LIBS folder)
    5. Make sure to add the right path in the `set` command in the root `CMakeLists.txt`
5. Download CUDA-Toolkit
    1. Got to `https://developer.nvidia.com/cuda-downloads?target_os=Windows&target_arch=x86_64&target_version=11&target_type=exe_local` or to `https://developer.nvidia.com/cuda-12-6-0-download-archive?target_os=Windows&target_arch=x86_64&target_version=11&target_type=exe_local` or search something like `cuda toolkit 12.6` (same version as your LibTorch)
    2. Download the installer
    3. (additinal installment for tensorflow) Go to `https://developer.nvidia.com/cuda-11-8-0-download-archive?target_os=Windows&target_arch=x86_64&target_version=11&target_type=exe_local` and download the exe file
    4. During the installment, choose custom installation and not express and only choose cuda to install not the other components
6. Download TensorFlow
    1. Visit https://www.tensorflow.org/install/lang_c
    2. Scroll down to `Download and extract`
    3. Click on the link behind `Windows GPU only`
    4. Extract the zip-file into a folder (maybe new CPP_LIBS folder)
    5. Make sure to add the right path in the `set` command in the root `CMakeLists.txt`
7. Download ONNX
    1. Got to https://github.com/microsoft/onnxruntime/releases
    2. Download compiled binaries, I chose: `onnxruntime-win-x64-gpu_cuda13-1.29.0.zip`
    3. Extract the zip-file into a folder (maybe new CPP_LIBS folder)
    4. Make sure to add the right path in the `set` command in the root `CMakeLists.txt`


Compile project via: `Project > Delete Cache and configure new`

-->



