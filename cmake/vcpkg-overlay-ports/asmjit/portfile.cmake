# Overlay port: asmjit upstream master. It follows microsoft/vcpkg's asmjit port
# (labelled 2025-10-13, building a commit from 2025-05-08); what differs is the
# revision and the header that carries the export switch, which upstream renamed
# from core/api-config.h to core/build_defs.h.
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO asmjit/asmjit
    REF c5e044a02494a0f01c2399940b7cd50e59880d67 # committed on 2026-11-25
    SHA512 a6c4bed8c02981eb66d85fc9ead732f414fc808fc5a9e6e09290566130c033e2d1ad648cfc3d5d14267d1ebd9f6cfc6cf59cb55ad8d3d043775cc8b7bb707d2b
    HEAD_REF master
)

string(COMPARE EQUAL "${VCPKG_LIBRARY_LINKAGE}" "static" ASMJIT_STATIC)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DASMJIT_STATIC=${ASMJIT_STATIC}
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/asmjit)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

if(VCPKG_LIBRARY_LINKAGE STREQUAL "static")
    vcpkg_replace_string("${CURRENT_PACKAGES_DIR}/include/asmjit/core/build_defs.h"
        "#if !defined(ASMJIT_STATIC)"
        "#if 0"
    )
endif()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
