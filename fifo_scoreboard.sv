class fifo_scoreboard extends uvm_scoreboard;
	`uvm_component_utils(fifo_scoreboard);
	uvm_analysis_imp#(fifo_transaction,fifo_scoreboard) scb_port;
	//single write so, no need of `uvm_analysis_imp_decl(_mon2)
    virtual fifo_interface scb_if;
	bit sb_full;
	bit sb_empty;
	bit [31:0] data_in;
    bit [31:0] data_out;
	bit [31:0] expected_data_q[$];	
    bit [31:0] actual_data_q[$];	
    fifo_transaction last_tx;
	function new(string name="fifo_scoreboard",uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		scb_port = new("scb_port",this);
        last_tx=fifo_transaction::type_id::create("last_tx");
      if(!uvm_config_db#(virtual fifo_interface)::get(this,"","name",scb_if))
        $display("Got interface");
	endfunction
    
	function void write(fifo_transaction tx);
      
     // if(scb_if.no_of_trans > 7) begin 
     //   $display("Enter ABOVE 7");
     //   sb_empty = tx.empty;
     //   sb_full  = tx.empty;
     // end
     // else begin
     //    $display("Enter UNDER 7");
        sb_empty =last_tx.empty;
        sb_full  =last_tx.full;
     // end
		
      if (tx.cs && tx.wr_en&& !tx.rd_en && !sb_full && tx.rst_n) begin
      
      		expected_data_q.push_back(tx.data_in);
            
        `uvm_info("SCOREBOARD", $sformatf("WRITE: Pushed 0x%0p into expected queue", expected_data_q), UVM_LOW);
          
      end
      else if (tx.cs  && !tx.wr_en && tx.rd_en && !sb_empty) begin
       
     		actual_data_q.push_back(tx.data_out);
        	`uvm_info("SCOREBOARD", $sformatf("WRITE: Pushed 0x%0p into Actual  queue", actual_data_q), UVM_LOW);
      		if (expected_data_q.size() == 0) begin
        		`uvm_error("SCOREBOARD", "READ: Expected queue is empty! Underflow?");
              `uvm_info("SCOREBOARD", $sformatf("READ OUT EXTRA packet  0x%0p into Actual  queue", actual_data_q), UVM_LOW);
      		end 
		
		    else begin
           
        	 bit [31:0] exp = expected_data_q.pop_front();
             bit [31:0] act = actual_data_q.pop_front();
             if (exp !== act) begin
          		`uvm_error("SCOREBOARD", $sformatf("READ MISMATCH: Expected=0x%0h, Got=0x%0h", exp, tx.data_out));
        	end
	       	else begin
          		`uvm_info("SCOREBOARD", $sformatf("READ MATCH: 0x%0h", tx.data_out), UVM_LOW);
        	end
      		end
    	end
      //else
      //  `uvm_error("SCOREBORAD","some TB issue")
      last_tx.copy(tx);

	endfunction
	 
	function void check_phase(uvm_phase phase);
   	if (expected_data_q.size() != 0) begin
     		`uvm_error("SCOREBOARD", $sformatf("CHECK: FIFO not empty at end of simulation. %0d items left.", expected_data_q.size()));
    	end
	endfunction

	
endclass
