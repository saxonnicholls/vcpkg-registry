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
        SHA512 7d59c14c2d3398c593ffb211ce815affc1cbcae71811cc545b4065149cd1d90cc461d5f9d0219feb8a11ffbf9464dab2456a4720ac082793e038d872830a6ca0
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
