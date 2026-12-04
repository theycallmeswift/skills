# slugkit

Shell helpers for turning titles into URL slugs. Bash only, no dependencies.

- `bin/slugify`: the CLI.
- `test/pre-push.sh`: the fast tests. Run it before each push.
- `test/run.sh`: every test, including the slow end-to-end tier. CI runs it
  on every PR.
