onerror {resume}
quietly virtual signal -install /tb_top/inf { /tb_top/inf/fifo[0:7]} FIFO0
quietly virtual signal -install /tb_top/inf { /tb_top/inf/fifo[0:32]} FIFO0001
quietly virtual signal -install /tb_top/inf { (context /tb_top/inf )&{fifo[32] , fifo[31] , fifo[30] , fifo[29] , fifo[28] , fifo[27] , fifo[26] , fifo[25] , fifo[24] , fifo[23] , fifo[22] , fifo[21] , fifo[20] , fifo[19] , fifo[18] , fifo[17] , fifo[16] , fifo[15] , fifo[14] , fifo[13] , fifo[12] , fifo[11] , fifo[10] , fifo[9] , fifo[8] , fifo[7] , fifo[6] , fifo[5] , fifo[4] , fifo[3] , fifo[2] , fifo[1] , fifo[0] }} FIFO_0
quietly virtual signal -install /tb_top/inf { (context /tb_top/inf )&{fifo[63] , fifo[62] , fifo[61] , fifo[60] , fifo[59] , fifo[58] , fifo[57] , fifo[56] , fifo[55] , fifo[54] , fifo[53] , fifo[52] , fifo[51] , fifo[50] , fifo[49] , fifo[48] , fifo[47] , fifo[46] , fifo[45] , fifo[44] , fifo[43] , fifo[42] , fifo[41] , fifo[40] , fifo[39] , fifo[38] , fifo[37] , fifo[36] , fifo[35] , fifo[34] , fifo[33] , fifo[32] }} FIFO_2
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_top/inf/clk
add wave -noupdate /tb_top/inf/rst_n
add wave -noupdate /tb_top/inf/cs
add wave -noupdate /tb_top/inf/wr_en
add wave -noupdate /tb_top/inf/rd_en
add wave -noupdate /tb_top/inf/data_in
add wave -noupdate /tb_top/inf/data_out
add wave -noupdate /tb_top/inf/empty
add wave -noupdate /tb_top/inf/full
add wave -noupdate /tb_top/inf/FIFO_0
add wave -noupdate /tb_top/inf/FIFO_2
add wave -noupdate /tb_top/inf/fifo
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {25 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 109
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {63 ns}
