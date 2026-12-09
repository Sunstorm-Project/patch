#!/bin/sh
# Run after installing SSTpatch on Solaris 7.
set -e
SST_PREFIX="${SST_PREFIX:-/opt/sst}"
PATCH=$SST_PREFIX/bin/patch

file "$PATCH" | grep -i sparc >/dev/null || exit 1
"$PATCH" --version

scratch=${TMPDIR:-/var/tmp}/sst-patch-test.$$
mkdir "$scratch"
trap 'cd /; rm -rf "$scratch"' 0
cd "$scratch"
echo before > sample
cat > sample.diff <<'PATCH_IN'
--- sample
+++ sample
@@ -1 +1 @@
-before
+after
PATCH_IN

"$PATCH" --batch -p0 < sample.diff
test "`cat sample`" = after
echo "PASS: patch unified-diff apply smoke test"
