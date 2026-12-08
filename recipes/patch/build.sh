PKG_CODE="SSTpatch"
VERSION="2.8"
URL="https://ftpmirror.gnu.org/gnu/patch/patch-2.8.tar.xz"
SHA256=""

build_patch() {
    banner "Building: patch ${VERSION}"
    local dest="${STAGING}/patch"
    rm -rf "$dest" "${WORK}/patch-${VERSION}"

    download "${URL}" "${SOURCES}/patch-${VERSION}.tar.xz"
    cd "$WORK" && tar xf "${SOURCES}/patch-${VERSION}.tar.xz"

    std_cross_build patch "${WORK}/patch-${VERSION}" "$dest" --disable-year2038 \
        --disable-nls

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/patch"
}
