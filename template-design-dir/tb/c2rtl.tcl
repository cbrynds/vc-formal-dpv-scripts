set_fml_appmode DPV

set N 16
set SPEC_NAME "spec"
set IMPL_NAME "impl"

proc compile_spec {} { 
    global SPEC_NAME
    create_design -name spec -top $dpv_wrapper -cov 
    cppan -I. "../src/cpp/${SPEC_NAME}.cpp"
    compile_design spec  
}

proc compile_impl {} {
    global IMPL_NAME N
    create_design -name impl -top ${IMPL_NAME}
    vcs -sverilog -pvalue+N=${N} "../src/rtl/${IMPL_NAME}.sv"
    compile_design impl
}

proc make {} { 
    if {[compile_spec] == 0} { 
        puts "Failure in compiling the specification model." 
    } 
    if {[compile_impl] == 0} { 
        puts "Failure in compiling the implementation model." 
    } 
    if {[compose] == 0} { 
        puts "Failure in composing the design." 
    } 
}

proc global_assumes {} {
    map_by_name -inputs -specphase 1 -implphase 1
    map_by_name -outputs -specphase 1 -implphase 1
}

proc ual {} {
    global_assumes
}

proc run_main {} {
    set_user_assumes_lemmas_procedure "ual"

    solveNB P1
    proofwait
    listproof -include {solve_time}
}

make
run_main