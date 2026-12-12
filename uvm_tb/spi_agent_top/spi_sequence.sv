class spi_sequence extends uvm_sequence #(spi_xtn);

	`uvm_object_utils(spi_sequence)
	
	function new(string name = "spi_sequence");
		super.new(name);
	endfunction
	
endclass

class spi_random_sequence extends spi_sequence;

	`uvm_object_utils(spi_random_sequence)
	
	extern function new(string name = "spi_random_sequence");
	extern task body();
endclass

function spi_random_sequence::new(string name = "spi_random_sequence");
	super.new(name);
endfunction

task spi_random_sequence::body();
	
	repeat(10) begin
	req = spi_xtn::type_id::create("req");
	start_item(req);
	assert(req.randomize());
	finish_item(req);
	end

endtask