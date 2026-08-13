# Automatic setup for vcpkg in manifest mode
set(VCPKG_ROOT_DIR "${CMAKE_SOURCE_DIR}/vcpkg" CACHE PATH "Path to vcpkg installation")

if(NOT EXISTS "${VCPKG_ROOT_DIR}/scripts/buildsystems/vcpkg.cmake")
    message(STATUS "vcpkg not found. Cloning into ${VCPKG_ROOT_DIR}...")
    find_package(Git REQUIRED)
    execute_process(
        COMMAND ${GIT_EXECUTABLE} clone https://github.com/microsoft/vcpkg.git "${VCPKG_ROOT_DIR}"
        RESULT_VARIABLE VCPKG_CLONE_RESULT
    )
    if(NOT VCPKG_CLONE_RESULT EQUAL 0)
        message(FATAL_ERROR "Failed to clone vcpkg repository.")
    endif()

    message(STATUS "Bootstrapping vcpkg...")
    execute_process(
        COMMAND "${VCPKG_ROOT_DIR}/bootstrap-vcpkg.bat" -disableMetrics
        WORKING_DIRECTORY "${VCPKG_ROOT_DIR}"
        RESULT_VARIABLE VCPKG_BOOTSTRAP_RESULT
    )
    if(NOT VCPKG_BOOTSTRAP_RESULT EQUAL 0)
        message(FATAL_ERROR "vcpkg bootstrap failed.")
    endif()
endif()

# Enable vcpkg manifest mode
set(VCPKG_MANIFEST_MODE ON CACHE BOOL "Enable vcpkg manifest mode")

# Set the toolchain file BEFORE project() call
set(CMAKE_TOOLCHAIN_FILE "${VCPKG_ROOT_DIR}/scripts/buildsystems/vcpkg.cmake"
    CACHE STRING "vcpkg toolchain file")







