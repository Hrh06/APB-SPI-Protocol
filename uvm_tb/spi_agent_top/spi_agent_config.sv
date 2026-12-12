class spi_agent_config extends uvm_object;
	`uvm_object_utils(spi_agent_config)
	
	virtual apb_spi_if vif;
	
	int no_of_agents = 1;
	
	uvm_active_passive_enum is_active = UVM_ACTIVE;
	
	function new(string name = "spi_agent_config");
		super.new(name);
	endfunction
endclass