# Run after NativeLink has compiled the PLL IP and mapped Intel libraries.
# In ModelSim: do /absolute/path/to/seance_07/01_pll/sim_pll.do
# Draft: individual operations validated, combined script not yet tested.
set source_dir [file dirname [file normalize [info script]]]
vlog -work work [file join $source_dir pll_test.v]
vsim -L altera_mf_ver -L fiftyfivenm_ver work.pll_test
add wave sim:/pll_test/clk
add wave sim:/pll_test/locked
add wave sim:/pll_test/clock
force -freeze sim:/pll_test/clk 0 0ns, 1 10ns -repeat 20ns
run 100 us
wave zoom full
