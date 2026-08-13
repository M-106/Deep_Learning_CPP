# Deep Learning CPP

Repo to learn Deep Learning with C++.


> Reference Repo: https://github.com/M-106/ONLY_FORK_Deep-Learning-with-C- from the book 'Deep Learning with C++'.


<br><br>


---
### Setup & Installation

I use Visual Studio Code with MSYS2 (UCRT64) + CMAKE + Ninja + vcpkg on Windows 11.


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





