PKG_CODE="SSTpatch"
VERSION="2.8.1"
URL="https://ftpmirror.gnu.org/gnu/patch/patch-2.8.1.tar.xz"
SHA256="3240c7959c5347c8ed347e3c4201c0337bf4240d5cf09d68889e58eeaba30e17"

build_patch() {
    banner "Building: patch ${VERSION}"
    local dest="${STAGING}/patch"
    rm -rf "$dest" "${WORK}/patch-${VERSION}"

    download "${URL}" "${SOURCES}/patch-${VERSION}.tar.xz" || return 1
    verify_sha256 "${SOURCES}/patch-${VERSION}.tar.xz" "${SHA256}" || return 1
    cd "$WORK" && tar xf "${SOURCES}/patch-${VERSION}.tar.xz"

    std_cross_build patch "${WORK}/patch-${VERSION}" "$dest" --disable-year2038 \
        --disable-nls

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/patch"
}
