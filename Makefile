clean:
	rm -fr work *~ *.log work transcript *.wlf *.vcd
comp:clean
	vlib work
	vlog +acc -sv ../DUT/fifo.sv +incdir+../DUT ../TB/tb_top.sv +incdir+../TB -l comp.log

test1:
	vsim -c +TEST +UVM_OBJECTION_TRACE tb_top -do "run -all;" -l sim.log
	#vsim -c +TEST +UVM_OBJECTION_TRACE -voptargs=+acc tb_top -do wave.do -l sim.log
test2:
	vsim -c +WRITE_TEST +UVM_OBJECTION_TRACE tb_top -do "run -all;" -l sim.log


regress: comp test1 
