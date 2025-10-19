class fifo_test extends uvm_test;
	`uvm_component_utils(fifo_test);
	fifo_env env;
	fifo_vseq_sequence vseq;
	function new(string name="fifo_test",uvm_component parent);
		super.new(name,parent);
		vseq = fifo_vseq_sequence::type_id::create("vseq");
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		env = fifo_env::type_id::create("env",this);
      
	endfunction
	
	task run_phase(uvm_phase phase);
		phase.raise_objection(this,"raise_objections");
		vseq.start(env.agt.sqncr);
      #40;
		phase.drop_objection(this,"drop_objections");

	endtask
endclass
