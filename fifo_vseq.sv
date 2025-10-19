class fifo_vseq_sequence extends uvm_sequence#(fifo_transaction);
	`uvm_object_utils(fifo_vseq_sequence)
	`uvm_declare_p_sequencer(fifo_sequencer)
	fifo_write_sequence wr_seq;
	fifo_read_sequence rd_seq;
  rand int trans;
	function new(string name="fifo_vseq_sequence");
		super.new(name);
		wr_seq = fifo_write_sequence::type_id::create("wr_seq");
      
		rd_seq = fifo_read_sequence::type_id::create("rd_seq");
	endfunction
	virtual task body();
       wait(p_sequencer.drv_if.rst_n==1);
      
      trans =$urandom_range(1,10);
      $display("No.OF Transactions:: %0d",trans);
      p_sequencer.drv_if.no_of_trans = trans;
      
      repeat(trans) begin 
        //@(posedge p_sequencer.drv_if.clk);
        wr_seq.start(p_sequencer);       
      end
      repeat(trans) begin
        rd_seq.start(p_sequencer);
        //@(posedge p_sequencer.drv_if.clk);
      end
      

   
   
        

	endtask
endclass
