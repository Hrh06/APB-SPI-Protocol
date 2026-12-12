class apb_agent_top extends uvm_env;
	`uvm_component_utils(apb_agent_top)
	
	apb_agent agnth[];
	apb_agent_config cfg;
	
	extern function new(string name = "apb_agent_top", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	
endclass

function apb_agent_top::new(string name = "apb_agent_top", uvm_component parent);
	super.new(name, parent);
endfunction

function void apb_agent_top::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	if(!uvm_config_db #(apb_agent_config)::get(this, "", "apb_agent_config", cfg))
		`uvm_fatal(get_type_name(), "APB config get method FAILED, did you set the object")
		
	foreach(cfg.no_of_agents[i])
		agnth[i] = apb_agent::type_id::create($sformatf("agnth[%0d]",i), this);
endfunction