#!/bin/bash
# run_one.sh <pkg_src_dir> <jobname> <backend> <timeout_secs> [extra flags...]
# Env: MEMCAP_KB — ulimit -v per job (default 32 GiB)
set -u
PKG_SRC=$1; JOB=$2; BACKEND=$3; TMO=$4; shift 4
ROOT=$HOME/nave-work/jobs/$JOB
rm -rf "$ROOT"; mkdir -p "$ROOT"
cp -r $HOME/nave-work/vendor "$ROOT/vendor"
cp -r "$PKG_SRC" "$ROOT/pkg"
cd "$ROOT/pkg" || exit 1
# Cap virtual memory so a runaway cvc5 (Groebner-basis blowup) fails with an
# allocation error instead of triggering the kernel OOM-killer and starving
# the machine (which also kills SSH sessions).
ulimit -v "${MEMCAP_KB:-33554432}"
date +%s > "$ROOT/started"
start=$(date +%s)
timeout "$TMO" $HOME/tools/nave/target/release/nave formal-verify \
  --backend "$BACKEND" --verbose info --debug-smt-file "$@" \
  > "$ROOT/stdout.log" 2> "$ROOT/stderr.log"
rc=$?
end=$(date +%s)
echo "rc=$rc elapsed=$((end-start))s" > "$ROOT/status"
[ -f out.smt2 ] && mv out.smt2 "$ROOT/out.smt2"
exit 0
