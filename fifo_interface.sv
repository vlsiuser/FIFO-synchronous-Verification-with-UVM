interface fifo_interface(input clk);
	logic cs;     // ch
        logic wr_en; 
        logic rd_en; 
        logic [DATA_WIDTH-1:0]  data_in;
        logic [DATA_WIDTH-1:0]  data_out;
        logic empty;
        logic full; 
  	    logic rst_n;
        logic no_of_trans;
	wire [DATA_WIDTH-1:0] fifo [0:FIFO_DEPTH-1];
  

	//Clocking block to introduce proper sampling delay
  clocking cb_drv@(posedge clk);
	    default input #0 output #0;
		input data_out,empty,full;
		output cs,wr_en,rd_en,data_in,rst_n;
  endclocking

  clocking cb_mon@(posedge clk);
		default input #0 output #0;
		input data_out,empty,full,cs,wr_en,rd_en,data_in,rst_n;
	endclocking
	//Mod Ports used to declare the directions of the signals
  modport driver(clocking cb_drv,input clk);
  modport monitor(clocking cb_mon,input clk);


endinterface
