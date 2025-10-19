class fifo_transaction extends uvm_sequence_item;
	//`uvm_object_utils(fifo_transaction)
	function new(string name="fifo_transaction");
		super.new(name);
	endfunction
	rand bit cs;    
	rand bit wr_en; 
	rand bit rd_en; 
	rand bit [DATA_WIDTH-1:0]  data_in;
	bit empty;
	bit full;
    bit [DATA_WIDTH-1:0] data_out;
    rand bit rst_n;
  
  constraint inputs{
  	soft rd_en== 1'b0;
  	soft wr_en==1'b0;
    soft rst_n==1;
  }
  
	`uvm_object_utils_begin(fifo_transaction)
	`uvm_field_int(cs,UVM_DEFAULT)
	`uvm_field_int(wr_en,UVM_DEFAULT)
	`uvm_field_int(rd_en,UVM_DEFAULT)
	`uvm_field_int(data_in,UVM_DEFAULT)
	`uvm_field_int(data_out,UVM_DEFAULT)
	`uvm_field_int(empty,UVM_DEFAULT)
	`uvm_field_int(full,UVM_DEFAULT)
    `uvm_field_int(rst_n,UVM_DEFAULT)
	`uvm_object_utils_end

	
endclass
