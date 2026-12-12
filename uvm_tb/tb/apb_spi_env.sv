class apb_spi_env extends uvm_env;
	
	`uvm_component_utils(apb_spi_env)
	
	env_config m_cfg;
	apb_agent_top ap_agt_top;
	spi_agent_top sp_agt_top;
	scoreboard sb;
	
	extern function new(string name = "apb_spi_env", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
endclass

function apb_spi_env::new(string name = "apb_spi_env", uvm_component parent);
	super.new(name, parent);
endfunction

function void apb_spi_env::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(env_config)::get(this, "", "env_config", m_cfg))
		`uvm_fatal(get_type_name(), "env config get method failed. have to set that?")
	
	if(m_cfg.has_apb_agent == 1) begin
		uvm_config_db #(apb_agent_config)::set(this, "*", "apb_agent_config", m_cfg.ap_cfg);
		
		ap_agt_top = apb_agent_top::type_id::create("ap_agt_top", this);
	end
	
	if(m_cfg.has_spi_agent == 1) begin
		uvm_config_db #(spi_agent_config)::set(this, "*", "spi_agent_config", m_cfg.sp_cfg);
		
		sp_agt_top = spi_agent_top::type_id::create("sp_agt_top", this);
	end
	
	if(m_cfg.has_scoreboard == 1)
		sb = scoreboard::type_id::create("sb", this);
endfunction

function void apb_spi_env::connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	if(m_cfg.has_apb_agent == 1)
		ap_agt_top.agnth.monh.apb_mon_port.connect(sb.apb_fifo.analysis_export);
		
	if(m_cfg.has_spi_agent == 1)
		sp_agt_top.agnth.monh.spi_mon_port.connect(sb.spi_fifo.analysis_export);
endfunction