class apb_sequence extends uvm_sequence #(apb_xtn);

	`uvm_object_utils(apb_sequence)
	
	function new(string name = "apb_sequence");
		super.new(name);
	endfunction
	
endclass

class apb_random_sequence extends apb_sequence;

	`uvm_object_utils(apb_random_sequence)
	
	extern function new(string name = "apb_random_sequence");
	extern task body();
endclass

function apb_random_sequence::new(string name = "apb_random_sequence");
	super.new(name);
endfunction

task apb_random_sequence::body();
	
	repeat(10) begin
	req = apb_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize());
	finish_item(req);
	end
	
endtask