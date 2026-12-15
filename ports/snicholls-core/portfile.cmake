# Header-only. In this repository the port builds the working tree (the CTest check.vcpkg); in the family registry
# the same file builds the release tag, with the archive's SHA512 filled in by the release tooling.
set(_tree "${CMAKE_CURRENT_LIST_DIR}/../../..")
if(EXISTS "${_tree}/include/snicholls/core/core.hpp")
    cmake_path(NORMAL_PATH _tree OUTPUT_VARIABLE SOURCE_PATH)
else()
    vcpkg_from_github(
        OUT_SOURCE_PATH SOURCE_PATH
        REPO saxonnicholls/core
        REF "v${VERSION}"
        SHA512 c4a7cba1b31fa0571e060a9f575892d20aa81ce90ee216710eeaed5821560953a1b2e1bca5dad5069d7eaa03b36e522f697e050228eaaa3e77ee394159b83d1e
        HEAD_REF main)
endif()

set(VCPKG_BUILD_TYPE release)
vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS -DSNICHOLLS_CORE_BUILD_TESTS=OFF -DSNICHOLLS_CORE_BUILD_BENCHMARKS=OFF -DSNICHOLLS_CORE_BUILD_DOCS=OFF)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME snicholls_core CONFIG_PATH lib/cmake/snicholls_core)
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/lib")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
