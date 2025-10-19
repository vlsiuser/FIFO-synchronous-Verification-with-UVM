class fifo_monitor extends uvm_monitor;
	`uvm_component_utils(fifo_monitor)
  	virtual fifo_interface mon_if;
	fifo_transaction tx;
    int capt;
  	uvm_analysis_port#(fifo_transaction) mon_port;
   
	function new(string name = "fifo_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual fifo_interface)::get(this,"","name",mon_if))begin
			`uvm_error("MONITOR","Not got Interface")
		end
		else
			`uvm_info(get_full_name(),$sformatf("GOT_INTERFACE"),UVM_NONE)	
		mon_port = new("mon_port",this);
	endfunction
  
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever begin
          tx=fifo_transaction::type_id::create("tx");
          @(mon_if.cb_mon);
          if(mon_if.cb_mon.rst_n) begin
			tx.data_in  = mon_if.cb_mon.data_in;
			tx.data_out = mon_if.cb_mon.data_out;	
			tx.cs	    = mon_if.cb_mon.cs;
			tx.wr_en    = mon_if.cb_mon.wr_en;
			tx.rd_en    = mon_if.cb_mon.rd_en;
			tx.full	    = mon_if.cb_mon.full;
            tx.rst_n	= mon_if.cb_mon.rst_n;
            tx.empty    = mon_if.cb_mon.empty;
          end
            else begin
              $display("Reset not Asserted");
            end
          
         	mon_port.write(tx);
          
         
          //`uvm_info("MONITOR",$sformatf("WR_EN %0h  %0t",tx.wr_en, $time),UVM_NONE)
          //`uvm_info("MONITOR",$sformatf("RD_EN %0h  %0t",tx.rd_en, $time),UVM_NONE)
          //`uvm_info("MONITOR",$sformatf("CS %0h ",tx.cs),UVM_NONE)
          //`uvm_info("MONITOR",$sformatf("DATA_IN %0h %0t",tx.data_in, $time),UVM_NONE)
          //`uvm_info("MONITOR",$sformatf("FULL %0h %0t",tx.full, $time),UVM_NONE)
          // `uvm_info("MONITOR",$sformatf("EMPTY %0h %0t",tx.empty, $time),UVM_NONE)
          // `uvm_info("MONITOR",$sformatf("DATA_OUT %0h %0t",tx.data_out, $time),UVM_NONE)
          
          
		end

	endtask
endclass


