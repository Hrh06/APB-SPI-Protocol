class spi_monitor extends uvm_monitor;
	`uvm_component_utils(spi_monitor)
	
	uvm_analysis_port #(spi_xtn) spi_mon_port;
	
	spi_agent_config cfg;
	
	virtual apb_spi_if.SPI_MON_MP vif;
	
	extern function new(string name = "spi_monitor", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	
endclass

function spi_monitor::new(string name = "spi_monitor", uvm_component parent);
	super.new(name, parent);
	spi_mon_port = new("spi_mon_port", this);
endfunction

function void spi_monitor::build_phase(uvm_phase phase);
	super.build_phase(phase);
	if(!uvm_config_db #(spi_agent_config)::get(this, "", "spi_agent_config", cfg))
		`uvm_fatal(get_type_name(), "spi agent config get method FAILED")
endfunction

function void spi_monitor::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	vif = cfg.vif;
endfunction