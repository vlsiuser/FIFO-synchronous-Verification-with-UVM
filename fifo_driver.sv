class fifo_driver extends uvm_driver#(fifo_transaction);
	`uvm_component_utils(fifo_driver)
	virtual fifo_interface drv_if;
	fifo_transaction tx;

 
	function new(string name="fifo_driver", uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual fifo_interface)::get(this,"","name",drv_if)) begin
			`uvm_error("","Not got the interface");
		end
     
     
	endfunction

	virtual task run_phase(uvm_phase phase);
		tx= fifo_transaction::type_id::create("tx");
        reset();
		forever 
		begin
		seq_item_port.get_next_item(tx);
          
	          //if(tx.rst_n)begin
	          drive_data();
	          @(drv_if.cb_drv); 
	          //end
	          // else $display("In reset Condition");
	       	  seq_item_port.put(tx);
	  	  seq_item_port.item_done();
                  //tx.print();
		end
	endtask
	task drive_data();
      		if (tx.wr_en) 	drv_if.cb_drv.data_in 	<= tx.data_in;
      		else drv_if.cb_drv.data_in 	<= 0;
		drv_if.cb_drv.cs 		<= tx.cs;
		drv_if.cb_drv.wr_en 		<= tx.wr_en;
		drv_if.cb_drv.rd_en 		<= tx.rd_en;
		//drv_if.cb_drv.data_in 	<= tx.data_in;
        	drv_if.cb_drv.rst_n 	<= tx.rst_n;
    
      
       
     // `uvm_info("DRIVER",$sformatf("CS %0h  %0t",drv_if.cb_drv.cs, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("WR_EN %0h  %0t",drv_if.cb_drv.wr_en, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("RD_EN %0h  %0t",drv_if.cb_drv.rd_en, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("DATA_IN %0h  %0t",drv_if.cb_drv.data_in, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("FULL %0h %0t",drv_if.cb_drv.full, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("EMPTY %0h %0t",drv_if.cb_drv.empty, $time),UVM_NONE)
     // `uvm_info("DRIVER",$sformatf("DATA_OUT %0h %0t",drv_if.cb_drv.data_out, $time),UVM_NONE)
  
    endtask
      task reset();
        $display("RESET_TASK");
        drv_if.cb_drv.cs 	<= 0;
	drv_if.cb_drv.wr_en 	<= 0;
	drv_if.cb_drv.rd_en 	<= 0;
	drv_if.cb_drv.data_in 	<= 0;
        drv_if.cb_drv.rst_n     <= 0;
        repeat(2) @(drv_if.cb_drv);
        drv_if.cb_drv.rst_n     <= 1;
      endtask
endclass
