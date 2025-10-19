class fifo_agent extends uvm_agent;
	`uvm_component_utils(fifo_agent)
	fifo_driver drv;
	fifo_sequencer sqncr;
	fifo_monitor mon;
	function new(string name="fifo_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		drv=fifo_driver::type_id::create("drv",this);
		sqncr=fifo_sequencer::type_id::create("sqncr",this);
		mon=fifo_monitor::type_id::create("mon",this);
	endfunction
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		drv.seq_item_port.connect(sqncr.seq_item_export);
	endfunction
	

endclass
