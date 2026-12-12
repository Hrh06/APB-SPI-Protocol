class apb_spi_test extends uvm_test;
	
	`uvm_component_utils(apb_spi_test)
	
	virtual apb_spi_if vif;
	
	env_config m_cfg;
	apb_spi_env env;
	apb_agent_config ap_cfg;
	spi_agent_config sp_cfg;
	
	bit has_apb_agent = 1;
	bit has_spi_agent = 1;
	
	extern function new(string name = "apb_spi_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void end_of_elaboration_phase(uvm_phase phase);
endclass

function apb_spi_test::new(string name = "apb_spi_test", uvm_component parent);
	super.new(name, parent);
endfunction

function void apb_spi_test::build_phase(uvm_phase phase);
	
	m_cfg = env_config::type_id::create("m_cfg", this);
	
	if(has_apb_agent) begin
		ap_cfg = apb_agent_config::type_id::create("ap_cfg");
		
		ap_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual apb_spi_if)::get(this, "", "vif", ap_cfg.vif))
			`uvm_fatal(get_type_name(), "Virtual interface get method is FAILED")
		
		m_cfg.ap_cfg = ap_cfg;
	end
	
	if(has_spi_agent) begin
		sp_cfg = spi_agent_config::type_id::create("sp_cfg");
		
		sp_cfg.is_active = UVM_ACTIVE;
		
		if(!uvm_config_db #(virtual apb_spi_if)::get(this, "", "vif", sp_cfg.vif))
			`uvm_fatal(get_type_name(), "Virtual interface get method is FAILED")
		
		m_cfg.sp_cfg = sp_cfg;
	end
	m_cfg.has_apb_agent = has_apb_agent;
	m_cfg.has_spi_agent = has_spi_agent;
	m_cfg.has_scoreboard = 1;
	
	uvm_config_db #(env_config)::set(this, "*", "env_config", m_cfg);
	
	env = apb_spi_env::type_id::create("env", this); 
endfunction

function void apb_spi_test::end_of_elaboration_phase(uvm_phase phase);
	uvm_top.print_topology();
endfunction

class random_sequence_test extends apb_spi_test;

	`uvm_component_utils(random_sequence_test)
	
	apb_random_sequence apb_rand_seqs;
	spi_random_sequence spi_rand_seqs;
	
	extern function new(string name = "random_sequence_test", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	
endclass

function random_sequence_test::new(string name = "random_sequence_test", uvm_component parent);
	super.new(name, parent);
endfunction

function void random_sequence_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction

task random_sequence_test::run_phase(uvm_phase phase);
	phase.raise_objection(this);
	
	apb_rand_seqs = apb_random_sequence::type_id::create("apb_rand_seqs");
	spi_rand_seqs = spi_random_sequence::type_id::create("spi_rand_seqs");
	apb_rand_seqs.start(env.ap_agt_top.agnth.seqrh);
	spi_rand_seqs.start(env.sp_agt_top.agnth.seqrh);
	
	phase.drop_objection(this);
endtask
