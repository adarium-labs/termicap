#!/bin/sh
# count_diagnostics.sh - count the compiler and project diagnostics of a build log.
#
# Counts the lines that are GNAT or GPRbuild diagnostics, and nothing else: a diagnostic starts at
# the beginning of a line with a source or project file name and a line and column number.
# Lines of Alire or GPRbuild that merely contain the word "warning:" or "error:" do not count.
#
# Counted:
#   file.adb:12:7: warning: ...            GNAT warning
#   file.adb:12:7: (style) ...             GNAT style message
#   file.adb:12:7: error: ...              GNAT error
#   file.adb:12:7: info|low|medium|high    GNAT info and check messages
#   file.gpr:3:8: <any text>               GPRbuild project-file message (it carries no severity word)
#   gprbuild: warning|error: ...           messages of the tools themselves
#
# Usage: tools/ci/count_diagnostics.sh <log>
#   stdout  the number of diagnostics
#   stderr  the diagnostic lines, when there are any
#   exit 0  the count was made, whatever its value
#   exit 2  usage error or unreadable log
#
# Portable POSIX sh. Example, in a workflow step with "set -o pipefail":
#   alr build 2>&1 | tee build.log
#   n=$(tools/ci/count_diagnostics.sh build.log)
#   test "$n" -eq 0
set -eu

if [ "$#" -ne 1 ] || [ ! -r "$1" ]; then
	echo "usage: $0 <log>" >&2
	exit 2
fi

pattern='^[^ :]+\.(ads|adb|gpr):[0-9]+:[0-9]+: (warning|error|\(style\)|info|low|medium|high)'
pattern="$pattern|^[^ :]+\\.gpr:[0-9]+:[0-9]+: "
pattern="$pattern|^(gprbuild|gnatmake|gnatbind|gnatlink|gcc): (warning|error): "

grep -E "$pattern" "$1" >&2 || true
count=$(grep -cE "$pattern" "$1" || true)
echo "$count"
