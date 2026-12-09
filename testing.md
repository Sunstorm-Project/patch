# GNU patch testing

The first Sunstorm package installed on Solaris 7 in an emulated
SPARCstation 4. The installed executable reported GNU patch 2.8.1,
resolved its libraries with `ldd -r`, and applied a unified diff to a
regular file.

Run the patch check in a writable directory.

```sh
echo before > sample
cat > sample.diff <<'PATCH'
--- sample
+++ sample
@@ -1 +1 @@
-before
+after
PATCH
/opt/sst/bin/patch --batch -p0 < sample.diff
test "`cat sample`" = after
```
