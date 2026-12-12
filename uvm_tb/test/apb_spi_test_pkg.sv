package apb_spi_test_pkg;
	import uvm_pkg::*;

	`include "apb_agent_config.sv"
	`include "spi_agent_config.sv"
	`include "env_config.sv"
	
	`include "apb_xtn.sv"
	`include "spi_xtn.sv"
	
	`include "apb_sequence.sv"
	`include "spi_sequence.sv"
	
	`include "apb_driver.sv"
	`include "apb_sequencer.sv"
	`include "apb_monitor.sv"
	`include "apb_agent.sv"
	`include "apb_agent_top.sv"
	
	`include "spi_driver.sv"
	`include "spi_sequencer.sv"
	`include "spi_monitor.sv"
	`include "spi_agent.sv"
	`include "spi_agent_top.sv"
	
	`include "scoreboard.sv"
	`include "apb_spi_env.sv"
	`include "apb_spi_test.sv"
endpackage