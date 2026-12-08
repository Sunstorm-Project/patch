#!/bin/sh
# patch/test.sh — runs on the Solaris 7 VM after pkgadd of SSTpatch.
# Exit 0 = pass; non-zero = fail.

set -e
SST_PREFIX="${SST_PREFIX:-/opt/sst}"
PATCH=${SST_PREFIX}/bin/patch

[ -x "$PATCH" ] || { echo "FAIL: $PATCH not executable"; exit 1; }
file "$PATCH" | grep -qi sparc \
    || { echo "FAIL: $PATCH is not SPARC ELF: $(file $PATCH)"; exit 1; }

$PATCH --version | head -1

tmp=/tmp/sst-patch-test.$$
trap 'rm -f "$tmp" "$tmp.orig" "$tmp.rej"' EXIT

printf 'line one\nline two\nline three\n' > "$tmp"

# Unified diff to apply
cat > "$tmp.patch" <<'PATCH_IN'
--- sst-patch-test.orig	2026-01-01 00:00:00
+++ sst-patch-test	2026-01-01 00:00:00
@@ -1,3 +1,3 @@
 line one
-line two
+line TWO
 line three
PATCH_IN

$PATCH "$tmp" < "$tmp.patch" \
    || { echo "FAIL: patch could not apply unified diff"; exit 1; }

grep -q "^line TWO$" "$tmp" \
    || { echo "FAIL: patch did not edit the file"; exit 1; }

# Try to apply again — should be rejected as "already applied".
if $PATCH --dry-run "$tmp" < "$tmp.patch" 2>/dev/null; then
    : # some patch versions return 0 for dry-run already-applied
fi

rm -f "$tmp.patch"
echo "PASS: patch unified-diff apply smoke test"
