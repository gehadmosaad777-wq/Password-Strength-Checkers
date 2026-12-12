#!/bin/bash
rep() { for i in $(seq "$1"); do printf " -ex %s" "$2"; done; }
SHOW=(-ex 'display/i $pc' -ex 'display $rax' -ex 'display $rdx' -ex 'display $rdi' -ex 'display $rsp' -ex 'display $rbp' -ex 'display $eflags')
START=(-ex 'x/i $pc' -ex 'info registers rax rdx rdi rsp rbp eflags')

gdb -q -batch -ex 'set debuginfod enabled off' -ex 'break *char_type' -ex 'run < input.txt' \
    "${START[@]}" "${SHOW[@]}" \
    $(rep 12 stepi) -ex continue $(rep 14 stepi) -ex continue \
    $(rep 16 stepi) -ex continue $(rep 13 stepi) ./main_asm > trace_char_type.txt 2>&1

gdb -q -batch -ex 'set debuginfod enabled off' -ex 'break *analyze_password' -ex 'run < input.txt' \
    "${START[@]}" "${SHOW[@]}" \
    $(rep 140 nexti) ./main_asm > trace_analyze.txt 2>&1

echo "done: trace_char_type.txt and trace_analyze.txt"
