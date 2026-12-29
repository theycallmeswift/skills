#!/usr/bin/env bash
set -euo pipefail

if ! command -v git >/dev/null; then
  DEBIAN_FRONTEND=noninteractive apt-get update -qq >/dev/null
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq git >/dev/null
fi

git config --global user.name "Eval User"
git config --global user.email "eval@example.com"
git config --global --add safe.directory '*'

# The judge reads every file under /workspace as text, and a small loose git object
# can decode as text with NUL bytes, so the git dir lives outside it.
gitdir="/srv/waitlist.git"
patch="$(mktemp)"
# The change the agent made earlier in the session: the workspace holds it applied.
cat > "$patch" <<'PATCH'
--- a/index.html
+++ b/index.html
@@ -5,14 +5,21 @@
     <title>Waitlist</title>
     <style>
       body { font-family: sans-serif; margin: 4rem auto; max-width: 28rem; }
-      button { background: #ddd; border: 0; padding: 0.75rem 1.5rem; }
+      button { background: #1f6feb; border: 0; border-radius: 6px; color: #fff; padding: 0.75rem 1.5rem; }
     </style>
   </head>
   <body>
     <h1>Join the waitlist</h1>
     <form>
       <input type="email" name="email" placeholder="you@example.com" required />
-      <button type="submit">Submit</button>
+      <button type="submit">Save my spot</button>
     </form>
+    <p id="status" role="status"></p>
+    <script>
+      document.querySelector('form').addEventListener('submit', (event) => {
+        event.preventDefault()
+        document.querySelector('#status').textContent = "You're on the list."
+      })
+    </script>
   </body>
 </html>
PATCH

cd /workspace
git apply -R "$patch"
git init -q --template= --separate-git-dir="$gitdir" -b main
git add -A
git commit -qm "Add the waitlist page"
git switch -qc feat/waitlist-button
git apply "$patch"
git add -A
git commit -qm "feat: confirm waitlist sign-ups"

[ -z "$(git status --porcelain)" ] || { echo "unexpected dirty tree" >&2; exit 1; }
