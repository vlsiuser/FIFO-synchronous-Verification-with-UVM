class fifo_sequencer extends uvm_sequencer#(fifo_transaction);
	`uvm_component_utils(fifo_sequencer)
    virtual fifo_interface drv_if;
	function new(string name="fifo_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual fifo_interface)::get(this,"","name",drv_if))
      `uvm_error("SEQUENCER",$sformatf("Not got the seq. handle"));
  endfunction
endclass

