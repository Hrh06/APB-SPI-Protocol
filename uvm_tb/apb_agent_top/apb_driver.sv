class apb_driver extends uvm_driver #(apb_xtn);
	`uvm_component_utils(apb_driver)
	
	apb_agent_config cfg;
	
	virtual apb_spi_if.APB_DRV_MP vif;
	
	extern function new(string name = "apb_driver", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern task send_to_dut(apb_xtn data);
endclass

function apb_driver::new(string name = "apb_driver", uvm_component parent);
	super.new(name, parent);
endfunction

function void apb_driver::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db #(apb_agent_config)::get(this, "", "apb_agent_config", cfg))
		`uvm_fatal(get_type_name(), "apb agent config get method FAILED")
endfunction

function void apb_driver::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	vif = cfg.vif;
endfunction

task apb_driver::run_phase(uvm_phase phase);
	
	forever begin
		seq_item_port.get_next_item(req);
		send_to_dut(req);
		seq_item_port.item_done();
	end

endtask

task apb_driver::send_to_dut(apb_xtn data);
	
	`uvm_info(get_type_name(), $sformatf("Printing from APB driver \n %s",data.sprint()), UVM_LOW)
endtask