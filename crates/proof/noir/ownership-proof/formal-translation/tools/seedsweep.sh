#!/bin/bash
# Seed-portfolio sweep over dumped SMT queries of still-open statements.
# Strategy: many SHORT cvc5 runs (default 300s) over variants that differ in
# random seed, assertion order, and ff-solver strategy; first answer decides.
SP=/tmp/claude-1000/-home-user-world-id-protocol/6058a172-32c2-4279-8fe4-d7e3fe41e7d3/scratchpad
SW=$HOME/nave-work/sweep
mkdir -p $SW/variants $SW/out
RES=$SW/results.log
TLIMIT=${TLIMIT:-300}
PAR=${PAR:-2}
MEMCAP_KB=${MEMCAP_KB:-12582912}   # 12 GiB per cvc5
ROUNDS=${ROUNDS:-24}               # x VARIANTS_PER_ROUND short runs max per target
VPR=${VPR:-6}

# open statements -> source dump (first existing file wins)
declare -A SRC
targets="s2_message_congruence s7_merkle_leaf_congruence s9a_merkle_root_depth2_index1 s9b_merkle_root_depth2_index2 p6b_commitment_deterministic p7_merkle_root_depth1_left p7_merkle_root_depth1_right p4_key_selection"

find_dump() { # <statement>
  for d in $HOME/nave-work/jobs/${1}__ff-split $HOME/nave-work/jobs/${1}__ff-gb; do
    [ -f "$d/out.smt2" ] && { echo "$d/out.smt2"; return; }
    [ -f "$d/pkg/out.smt2" ] && { echo "$d/pkg/out.smt2"; return; }
  done
}

run_variant() { # <statement> <variant-id> <seed> <solver>
  local st=$1 vid=$2 seed=$3 solver=$4
  local vf=$SW/variants/${st}__${vid}.smt2
  python3 $SP/make_variant.py "${SRC[$st]}" "$vf" "$seed" "$solver" || return
  ( ulimit -v $MEMCAP_KB
    timeout $TLIMIT $HOME/.local/bin/cvc5 -q --no-interactive --lang smt2 --produce-models --incremental \
      --seed=$seed --random-freq=0.05 "$vf" > $SW/out/${st}__${vid}.out 2>/dev/null )
  local verdict=$(grep -m1 -E '^(sat|unsat)$' $SW/out/${st}__${vid}.out)
  if [ -n "$verdict" ]; then
    echo "DECIDED $st $verdict (variant=$vid seed=$seed solver=$solver tlimit=${TLIMIT}s)" >> $RES
    touch $SW/decided_$st
  fi
  rm -f "$vf"
}

for round in $(seq 1 $ROUNDS); do
  active=0
  for st in $targets; do
    [ -f $SW/decided_$st ] && continue
    if [ -z "${SRC[$st]:-}" ]; then
      f=$(find_dump $st); [ -z "$f" ] && continue
      cp "$f" $SW/${st}.smt2 && SRC[$st]=$SW/${st}.smt2
      echo "SOURCE $st <- $f" >> $RES
    fi
    active=1
    pids=()
    for k in $(seq 1 $VPR); do
      vid="r${round}k${k}"
      seed=$(( (round - 1) * VPR + k - 1 ))
      if [ $((k % 2)) -eq 0 ]; then solver=gb; else solver=split; fi
      run_variant $st $vid $seed $solver &
      pids+=($!)
      while [ $(jobs -rp | wc -l) -ge $PAR ]; do wait -n; done
    done
    wait
    [ -f $SW/decided_$st ] && echo "STOP $st after round $round" >> $RES
  done
  [ $active -eq 0 ] && sleep 120   # no dumps yet; wait for fleet to produce some
  alldone=1
  for st in $targets; do [ ! -f $SW/decided_$st ] && alldone=0; done
  [ $alldone -eq 1 ] && break
done
echo "SWEEP COMPLETE $(date '+%F %T')" >> $RES
