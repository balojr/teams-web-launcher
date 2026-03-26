#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${1:-1.0.0}"
PKG_NAME="teams-web-launcher"
DIST_DIR="${ROOT_DIR}/dist"
BUILD_DIR="${ROOT_DIR}/build"

has_tool() {
  command -v "$1" >/dev/null 2>&1
}

build_deb() {
  if ! has_tool dpkg-deb; then
    printf 'Skipping .deb build (missing tool: dpkg-deb).\n'
    return 0
  fi

  local deb_root="${BUILD_DIR}/deb/${PKG_NAME}_${VERSION}_all"
  local deb_debian="${deb_root}/DEBIAN"

  rm -rf "$deb_root"
  mkdir -p "$deb_debian" "${deb_root}/usr/bin" "${deb_root}/usr/share/applications"

  sed "s/@VERSION@/${VERSION}/g" "${ROOT_DIR}/packaging/deb/control.in" >"${deb_debian}/control"
  install -m 0755 "${ROOT_DIR}/packaging/deb/postinst" "${deb_debian}/postinst"
  install -m 0755 "${ROOT_DIR}/packaging/deb/postrm" "${deb_debian}/postrm"
  install -m 0755 "${ROOT_DIR}/app/teams-web-launcher" "${deb_root}/usr/bin/teams-web-launcher"
  install -m 0644 "${ROOT_DIR}/app/teams-web-launcher.desktop" "${deb_root}/usr/share/applications/teams-web-launcher.desktop"

  dpkg-deb --build "$deb_root" "${DIST_DIR}/${PKG_NAME}_${VERSION}_all.deb"
}

build_rpm() {
  if ! has_tool rpmbuild; then
    printf 'Skipping .rpm build (missing tool: rpmbuild).\n'
    return 0
  fi

  if ! has_tool tar; then
    printf 'Skipping .rpm build (missing tool: tar).\n'
    return 0
  fi

  local rpm_topdir="${BUILD_DIR}/rpm"
  local src_stage="${BUILD_DIR}/src/${PKG_NAME}-${VERSION}"

  rm -rf "$rpm_topdir" "$src_stage"
  mkdir -p "${rpm_topdir}/BUILD" "${rpm_topdir}/RPMS" "${rpm_topdir}/SOURCES" "${rpm_topdir}/SPECS" "${rpm_topdir}/SRPMS"
  mkdir -p "$src_stage"

  cp -r "${ROOT_DIR}/app" "$src_stage/"
  cp "${ROOT_DIR}/README.md" "$src_stage/"
  cp "${ROOT_DIR}/LICENSE" "$src_stage/"

  tar -C "${BUILD_DIR}/src" -czf "${rpm_topdir}/SOURCES/${PKG_NAME}-${VERSION}.tar.gz" "${PKG_NAME}-${VERSION}"

  sed "s/@VERSION@/${VERSION}/g" "${ROOT_DIR}/packaging/rpm/teams-web-launcher.spec.in" >"${rpm_topdir}/SPECS/${PKG_NAME}.spec"

  rpmbuild --define "_topdir ${rpm_topdir}" -bb "${rpm_topdir}/SPECS/${PKG_NAME}.spec"

  find "${rpm_topdir}/RPMS" -name "*.rpm" -exec cp {} "${DIST_DIR}/" \;
}

main() {
  mkdir -p "$DIST_DIR" "$BUILD_DIR"

  build_deb
  build_rpm

  printf 'Build complete. Artifacts currently in %s:\n' "$DIST_DIR"
  ls -1 "$DIST_DIR" 2>/dev/null || true
}

main "$@"
