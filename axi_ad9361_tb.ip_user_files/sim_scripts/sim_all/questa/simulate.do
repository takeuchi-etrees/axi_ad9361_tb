onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib sim_all_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {sim_all.udo}

run -all

quit -force
