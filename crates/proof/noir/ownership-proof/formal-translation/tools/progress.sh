#!/bin/bash
# Progress dashboard for the NAVe verification fleet.
# Usage: bash ~/nave-work/progress.sh          (render once)
#        watch -n 30 bash ~/nave-work/progress.sh   (live, e.g. inside tmux)
SP=/tmp/claude-1000/-home-user-world-id-protocol/6058a172-32c2-4279-8fe4-d7e3fe41e7d3/scratchpad
QUEUES="$SP/jobs_main.txt $SP/jobs_heavy.txt"

fmt_t() { local s=$1; printf '%d:%02d:%02d' $((s/3600)) $((s%3600/60)) $((s%60)); }

now=$(date +%s)
printf '%-45s %-14s %-9s %-6s %s\n' "JOB" "STATE" "ELAPSED" "MEM" "VC-PROGRESS / VERDICTS"
printf '%.0s-' {1..115}; echo
total=0; done_n=0
for q in $QUEUES; do
  [ -f "$q" ] || continue
  while read -r pkg job be tmo extra; do
    [ -z "$job" ] && continue
    total=$((total+1))
    d=$HOME/nave-work/jobs/$job
    state=queued; elapsed=-; mem=-; vc=-
    if [ -d "$d" ]; then
      st=$(cat $d/status 2>/dev/null)
      smt=$d/pkg/out.smt2
      if [ -n "$st" ]; then
        done_n=$((done_n+1))
        rc=$(sed 's/rc=\([0-9]*\).*/\1/' <<<"$st")
        el=$(grep -o 'elapsed=[0-9]*' <<<"$st" | cut -d= -f2)
        elapsed=$(fmt_t ${el:-0})
        case $rc in
          0)   state=done ;;
          124) state="TIMEOUT($(fmt_t $tmo))" ;;
          101|1) state=MEM-CAP/err ;;
          *)   state="exit=$rc" ;;
        esac
        # verdicts from the report
        vc=$(sed 's/\x1b\[[0-9;]*m//g' $d/stderr.log 2>/dev/null | grep -oE ': (Verified|Falsified|Unknown)' | sort | uniq -c | awk '{printf "%s×%s ", $3, $1}' | sed 's/[:×] /×/;s/: //g')
        [ -z "$vc" ] && vc=$(grep -q 'Execution check' $d/stderr.log 2>/dev/null && sed 's/\x1b\[[0-9;]*m//g' $d/stderr.log | grep -oE 'Execution check: \w+' | tail -1)
        [ -z "$vc" ] && vc="-"
      else
        s0=$(cat $d/started 2>/dev/null || stat -c %Y $d 2>/dev/null)
        elapsed=$(fmt_t $((now-${s0:-now})))
        # live memory of this job's cvc5/nave (match by cwd)
        memkb=0
        for p in $(ps -eo pid,comm | awk '$2=="cvc5"||$2=="nave"{print $1}'); do
          cw=$(readlink /proc/$p/cwd 2>/dev/null)
          [ "$cw" = "$d/pkg" ] && memkb=$((memkb + $(awk '/VmRSS/{print $2}' /proc/$p/status 2>/dev/null || echo 0)))
        done
        [ $memkb -gt 0 ] && mem=$((memkb/1024/1024))G
        if [ ! -f "$smt" ]; then
          state=compiling
        else
          n=$(grep -c 'declare-const actlit_' "$smt" 2>/dev/null)
          k=$(grep -c 'check-sat' "$smt" 2>/dev/null)
          v=$(grep -c 'assert.*(not[[:space:]]*actlit' "$smt" 2>/dev/null)
          f=$(grep -c 'get-model' "$smt" 2>/dev/null)
          if [ "${k:-0}" -eq 0 ]; then
            state=translating
            vc="$(wc -l < "$smt") smt lines"
          else
            state="solving"
            vc="VC $k/${n:-?} started, ${v:-0} verified, ${f:-0} falsified"
          fi
        fi
      fi
    fi
    printf '%-45s %-14s %-9s %-6s %s\n' "$job" "$state" "$elapsed" "$mem" "$vc"
  done < "$q"
done
printf '%.0s-' {1..115}; echo
echo "jobs finished: $done_n/$total   host mem: $(free -g | awk 'NR==2{print $3"G used / "$2"G"}')   $(date '+%F %T')"
