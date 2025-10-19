import uvm_pkg :: *;
`include "uvm_macros.svh"
 parameter DATA_WIDTH = 32;
 parameter FIFO_DEPTH = 8;
`include "fifo_interface.sv"
`include "fifo_transaction.sv"
`include "fifo_sequencer.sv"
`include "fifo_read_seq.sv"
`include "fifo_write_seq.sv"
`include "fifo_vseq.sv"
`include "fifo_monitor.sv"
`include "fifo_driver.sv"

`include "fifo_agent.sv"
`include "fifo_scoreboard.sv"
`include "fifo_env.sv"
`include "fifo_test.sv"

`timescale 1ns/1ps;
module tb_top;

bit clk;
int i;
  
fifo_interface inf(clk);
initial begin
	clk=0;
	forever #5 clk = ~clk;
end
//always #5 clk = ~clk;


initial begin
	uvm_config_db#(virtual fifo_interface)::set(null,"*","name",inf);
end
  
fifo_sync dut_inst(.clk(clk),
           .rst_n(inf.rst_n),
		   .cs(inf.cs),
		   .wr_en(inf.wr_en),
		   .rd_en(inf.rd_en),
		   .data_in(inf.data_in),
		   .data_out(inf.data_out),
		   .empty(inf.empty),
           .full(inf.full));

assign inf.fifo=dut_inst.fifo;

initial begin
	//if($test$plusargs("TEST"))begin
  run_test("fifo_test");
	//end
end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_top);
    $dumpvars(0,tb_top.inf);
    $dumpvars(0,dut_inst);
     
  end
endmodule

