class spi_agent_top extends uvm_env;
	`uvm_component_utils(spi_agent_top)
	
	spi_agent agnth[];
	
	spi_agent_config cfg;
	
	extern function new(string name = "spi_agent_top", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	
endclass

function spi_agent_top::new(string name = "spi_agent_top", uvm_component parent);
	super.new(name, parent);
endfunction

function void spi_agent_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(spi_agent_config)::get(this, "", "spi_agent_config", cfg))
		`uvm_fatal(get_type_name(), "SPI agent config get method FAILED. Have you set the config")
	
	foreach(cfg.no_of_agents)
		agnth[i] = spi_agent::type_id::create($sformatf("agnth[%0d]", i), this);
endfunction