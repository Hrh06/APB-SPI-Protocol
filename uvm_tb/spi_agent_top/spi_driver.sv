class spi_driver extends uvm_driver #(spi_xtn);
	`uvm_component_utils(spi_driver)
	
	spi_agent_config cfg;
	
	virtual apb_spi_if.SPI_DRV_MP vif;
	
	extern function new(string name = "spi_driver", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);	
	extern task send_to_dut(spi_xtn data);
endclass

function spi_driver::new(string name = "spi_driver", uvm_component parent);
		super.new(name, parent);
	endfunction
	
function void spi_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db #(spi_agent_config)::get(this, "", "spi_agent_config", cfg))
		`uvm_fatal(get_type_name(), "spi agent config get method FAILED")
endfunction

function void spi_driver::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	vif = cfg.vif;
endfunction

task spi_driver::run_phase(uvm_phase phase);
	forever begin
		seq_item_port.get_next_item(req);
		send_to_dut(req);
		seq_item_port.item_done();
	end
endtask

task spi_driver::send_to_dut(spi_xtn data);
	
	`uvm_info(get_type_name(), $sformatf("Printing from SPI driver \n %s",data.sprint()), UVM_LOW)
	
endtask