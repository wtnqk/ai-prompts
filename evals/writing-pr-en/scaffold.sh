#!/bin/sh
set -eu
cat > change.diff <<'EOT'
diff --git a/retry.py b/retry.py
--- a/retry.py
+++ b/retry.py
@@ -1,14 +1,19 @@
 import time

-def call_with_retry(fn, attempts=3):
+def call_with_retry(fn, attempts=3, base_delay=0.5):
     last = None
-    for _ in range(attempts):
+    for n in range(attempts):
         try:
             return fn()
         except ConnectionError as error:
             last = error
-            time.sleep(0.5)
+            if n < attempts - 1:
+                time.sleep(base_delay * 2 ** n)
     raise last
diff --git a/test_retry.py b/test_retry.py
--- a/test_retry.py
+++ b/test_retry.py
@@ -10,3 +10,14 @@ def test_gives_up_after_attempts():
         call_with_retry(always_fails, attempts=2)
     assert calls == 2
+
+def test_waits_longer_each_time(monkeypatch):
+    sleeps = []
+    monkeypatch.setattr(time, "sleep", sleeps.append)
+    with pytest.raises(ConnectionError):
+        call_with_retry(always_fails, attempts=4, base_delay=1)
+    assert sleeps == [1, 2, 4]
EOT
