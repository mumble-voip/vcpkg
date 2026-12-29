vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO davidebeatrici/ipxx
    REF "v${VERSION}"
    SHA512 9176ebebf876298a4814b77110c6bb8c63326464e6f0826aefe50847ea85f76b069c2a5e1f6a654efcf645b610eb5696af70bb1cbfe4dd7b15a54f9f94927ea3
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DIPXX_BUILD_TESTS=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/${PORT}")

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug"
    "${CURRENT_PACKAGES_DIR}/lib"
)

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
