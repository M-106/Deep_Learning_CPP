// -----------
// > Imports <
// -----------
#include "setup_test.h"

#include <iostream>
#include <iomanip>
#include <string>

// LibTorch headers
#include <torch/torch.h>

// If CUDA support is compiled, include CUDA functions for device properties
#if defined(USE_CUDA) || defined(TORCH_USE_CUDA)
#include <c10/cuda/CUDAFunctions.h>
#endif

// TensorFlow C-API header
#include <tensorflow/c/c_api.h>

// ONNX
#include <onnxruntime_cxx_api.h>
// #include <onnx/onnx_pb.h>



// -------------
// > Test Code <
// -------------
static void check_torch_environment() {
    std::cout << "========================================\n";
    std::cout << "        Checking LibTorch Setup         \n";
    std::cout << "========================================\n";

    // 1. Print LibTorch Version
    std::cout << "[Torch] Version: " << TORCH_VERSION << "\n";

    // 2. Check CUDA Availability
    bool cuda_available = torch::cuda::is_available();
    std::cout << "[Torch] CUDA Available: "
        << (cuda_available ? "YES" : "NO") << "\n";

    if (cuda_available) {
        int device_count = static_cast<int>(torch::cuda::device_count());
        std::cout << "[Torch] CUDA Device Count: " << device_count << "\n";

        for (int i = 0; i < device_count; ++i) {
            // torch::Device device(torch::kCUDA, static_cast<c10::DeviceIndex>(i));
            torch::Device device(torch::kCUDA, i);

            // Create a small tensor directly on GPU to verify memory allocation & execution
            torch::Tensor tensor = torch::ones({ 2, 3 }, torch::dtype(torch::kFloat32).device(device));

            // Fetch device properties using c10::cuda
            std::string device_name = "NVIDIA CUDA Device";
#if defined(USE_CUDA) || defined(TORCH_USE_CUDA)
            // auto props = c10::cuda::get_device_properties(static_cast<c10::DeviceIndex>(i));
            auto props = c10::cuda::get_device_properties(i);
            if (props) {
                device_name = props->name;
            }
#endif

            std::cout << "[Torch] Device [" << i << "]: " << device_name << "\n";
            std::cout << "[Torch] GPU Tensor Test Sum: " << tensor.sum().item<float>() << " (Expected: 6.0)\n";
        }
    }
    else {
        std::cout << "[Torch] Running CPU Fallback Tensor Test...\n";
        torch::Tensor tensor = torch::ones({ 2, 3 });
        std::cout << "[Torch] CPU Tensor Test Sum: " << tensor.sum().item<float>() << " (Expected: 6.0)\n";
    }
    std::cout << "\n";
}


static void check_tensorflow_environment() {
    std::cout << "========================================\n";
    std::cout << "    Checking TensorFlow C-API Setup     \n";
    std::cout << "========================================\n";

    // 1. Print TensorFlow Version
    std::cout << "[TensorFlow] C-API Version: " << TF_Version() << "\n";

    // 2. Query Available Devices for GPU support
    TF_Status* status = TF_NewStatus();
    TF_SessionOptions* opts = TF_NewSessionOptions();

    TF_Graph* graph = TF_NewGraph();
    TF_Session* session = TF_NewSession(graph, opts, status);

    if (TF_GetCode(status) != TF_OK) {
        std::cerr << "[TensorFlow] Error creating session: " << TF_Message(status) << "\n";
    }
    else {
        TF_DeviceList* devices = TF_SessionListDevices(session, status);
        if (TF_GetCode(status) == TF_OK) {
            int num_devices = TF_DeviceListCount(devices);
            std::cout << "[TensorFlow] Total Devices Detected: " << num_devices << "\n";

            bool gpu_found = false;
            for (int i = 0; i < num_devices; ++i) {
                const char* name = TF_DeviceListName(devices, i, status);
                const char* type = TF_DeviceListType(devices, i, status);
                int64_t bytes = TF_DeviceListMemoryBytes(devices, i, status);

                std::cout << "  - Device [" << i << "]: " << (type ? type : "Unknown")
                    << " | Name: " << (name ? name : "Unknown")
                    << " | Memory: " << (bytes / (1024 * 1024)) << " MB\n";

                if (type && std::string(type) == "GPU") {
                    gpu_found = true;
                }
            }

            std::cout << "[TensorFlow] GPU Available: " << (gpu_found ? "YES" : "NO") << "\n";

            // Korrigiert: Richtige Cleanup-Funktion aufrufen
            TF_DeleteDeviceList(devices);
        }
        else {
            std::cerr << "[TensorFlow] Error listing devices: " << TF_Message(status) << "\n";
        }

        TF_CloseSession(session, status);
        TF_DeleteSession(session, status);
    }

    TF_DeleteGraph(graph);
    TF_DeleteSessionOptions(opts);
    TF_DeleteStatus(status);
    std::cout << "\n";
}


void check_onnx_environment() {
    std::cout << "========================================\n";
    std::cout << "       Checking ONNX Runtime Setup      \n";
    std::cout << "========================================\n";

    try {
        // Initialize ONNX Runtime Environment
        Ort::Env env(ORT_LOGGING_LEVEL_WARNING, "ONNX_Setup_Test");

        std::cout << "[ONNX] ONNX Runtime C++ API initialized successfully!\n";

        // Optional: Check available execution providers (CPU / CUDA / DirectML)
        auto providers = Ort::GetAvailableProviders();
        std::cout << "[ONNX] Available Providers:\n";
        for (const auto& provider : providers) {
            std::cout << "  - " << provider << "\n";
        }
    }
    catch (const Ort::Exception& e) {
        std::cerr << "[ONNX Error] " << e.what() << "\n";
    }
    std::cout << "\n";
}

/*
void check_onnx_environment() {
    std::cout << "========================================\n";
    std::cout << "        Checking ONNX Model Setup       \n";
    std::cout << "========================================\n";

    // Verify protobuf initialization for ONNX
    GOOGLE_PROTOBUF_VERIFY_VERSION;
    std::cout << "[ONNX] C++ API initialized successfully!\n";
    std::cout << "[ONNX] Protobuf version used by ONNX: " << GOOGLE_PROTOBUF_VERSION << "\n\n";
}*/



// -------------
// > Executive <
// -------------
bool run_environment_checks() {
    try {
        check_torch_environment();
        check_tensorflow_environment();
        check_onnx_environment();
        return true;
    }
    catch (const std::exception& e) {
        std::cerr << "[ERROR] Exception caught during setup check: " << e.what() << "\n";
        return false;
    }
}


int main() {
    std::cout << "Starting Deep Learning Environment Verification...\n\n";
    bool success = run_environment_checks();

    if (success) {
        std::cout << "Verification completed successfully!\n";
    }
    else {
        std::cout << "Verification failed!\n";
    }

    return success ? 0 : 1;
}













