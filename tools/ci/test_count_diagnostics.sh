#!/bin/sh
# test_count_diagnostics.sh - check tools/ci/count_diagnostics.sh against sample logs.
#
# The sample lines are real GNAT 15 and GPRbuild output.
#
# Usage: tools/ci/test_count_diagnostics.sh
#   exit 0  every case gives the expected count
#   exit 1  at least one case differs
set -eu

here=$(dirname "$0")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failed=0

# expect <name> <expected count>; the log is read from the standard input.
expect() {
	cat >"$tmp/log"
	got=$("$here/count_diagnostics.sh" "$tmp/log" 2>/dev/null)
	if [ "$got" = "$2" ]; then
		echo "ok   $1 ($got)"
	else
		echo "FAIL $1: expected $2, got $got"
		failed=1
	fi
}

expect "clean log" 0 <<'EOF'
Note: Building da1_demo=1.0.0/da1_demo.gpr...
Compile
   [Ada]          da1_demo.adb
Bind
   [gprbind]      da1_demo.bexch
Link
   [link]         da1_demo.adb
Success: Build finished successfully in 0.55 seconds.
EOF

expect "GNAT warning" 1 <<'EOF'
Compile
   [Ada]          da1_demo.adb
da1_demo.adb:47:14: warning: procedure "Never_Called" is not referenced [-gnatwu]
Success: Build finished successfully in 0.55 seconds.
EOF

expect "GNAT style message" 1 <<'EOF'
da1_demo.adb:46:25: (style) trailing spaces not permitted [-gnatyb]
EOF

expect "GNAT errors" 2 <<'EOF'
da1_demo.adb:48:34: error: division by zero
da1_demo.adb:48:34: error: static expression fails Constraint_Check
   compilation of da1_demo.adb failed
gprbuild: *** compilation phase failed
ERROR: Compilation failed.
EOF

expect "GNAT warning, path with a space" 1 <<'EOF'
Compile
   [Ada]          demo.adb
dir with space/demo.adb:12:3: warning: variable "X" is not referenced [-gnatwu]
EOF

expect "project file error" 1 <<'EOF'
p.gpr:3:08: undefined attribute "bogus"
gprbuild: "/tmp/gprt/p.gpr" processing failed
ERROR: Command ["gprbuild", "-P", "/tmp/gprt/p.gpr"] exited with code 5
EOF

expect "word warning: outside a diagnostic" 0 <<'EOF'
warning: the index is older than the crate manifest, error: none
Note: no warning: here either, see src/x.adb:1:1 for an error: of the past
   Checking out the "warning: x" crate
ERROR: not a diagnostic of the compiler
EOF

exit "$failed"
