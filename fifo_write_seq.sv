class fifo_write_sequence extends uvm_sequence#(fifo_transaction);
	`uvm_object_utils(fifo_write_sequence)
	fifo_transaction tx;
	`uvm_declare_p_sequencer(fifo_sequencer)
	function new(string name="fifo_write_sequence");
		super.new(name);
	endfunction
	virtual task body();
		super.body();
		tx=fifo_transaction::type_id::create("tx");
		//`uvm_do(tx);
		start_item(tx);
        wait (p_sequencer.drv_if.rst_n== 1);
        assert(tx.randomize() with{tx.wr_en==1;tx.rd_en==0; tx.cs==1;tx.rst_n==1;});
		finish_item(tx);
	endtask
endclass
