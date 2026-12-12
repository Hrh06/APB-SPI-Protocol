class env_config extends uvm_object;
	
	`uvm_object_utils(env_config)
	
	bit has_apb_agent = 1;
	bit has_spi_agent = 1;
	bit has_scoreboard = 0;
	
	apb_agent_config ap_cfg;
	spi_agent_config sp_cfg;
	function new(string name = "env_config");
		super.new(name);
	endfunction
endclass