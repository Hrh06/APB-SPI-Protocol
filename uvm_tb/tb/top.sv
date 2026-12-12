module top;
	
	//import test pkg
	import apb_spi_test_pkg::*;
	
	//import uvm pkg
	import uvm_pkg::*;
	
	//include uvm macros
	`include "uvm_macros.svh"
	
	//create clock
	bit clock = 0;
	
	always #5 clock = ~clock;
	
	//instantiate interface
	apb_spi_if DUV_IF(clock);
	
	//instantiate dut
	apb_spi_core DUT(.PCLK(DUV_IF.PCLK),
			.PRESET_n(DUV_IF.PRESET_n),
			.PWRITE_i(DUV_IF.PWRITE_i),
			.PSEL_i(DUV_IF.PSEL_i),
			.PENABLE_i(DUV_IF.PENABLE_i),
			.PWDATA_i(DUV_IF.PWDATA_i),
			.PADDR_i(DUV_IF.PADDR_i),
			.PREADY_o(DUV_IF.PREADY_o),
			.PSLVERR_o(DUV_IF.PSLVERR_o),
			.PRDATA_o(DUV_IF.PRDATA_o),
			.miso_i(DUV_IF.miso_i),
			.mosi_o(DUV_IF.mosi_o),
			.sclk_o(DUV_IF.sclk_o),
			.ss_o(DUV_IF.ss_o),
			.spi_interrupt_request_o(DUV_IF.spi_interrupt_request_o));
	
	initial begin
	
		//set the virtual interface to the config db
		uvm_config_db #(virtual apb_spi_if)::set(null, "uvm_test_top", "vif", DUV_IF);
		
		run_test("random_sequence_test");
	end
endmodule