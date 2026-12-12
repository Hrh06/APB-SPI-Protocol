class spi_xtn extends uvm_sequence_item;
	`uvm_object_utils(spi_xtn)
	
	rand bit miso_i;
	bit ss_o;
	bit spi_interrupt_request_o;
	bit mosi_o;
	
	extern function new(string name = "spi_xtn");
	extern function void do_copy(uvm_object rhs);
	extern function bit do_compare(uvm_object rhs, uvm_comparer comparer);
	extern function void do_print(uvm_printer printer);
	
endclass

function spi_xtn::new(string name = "spi_xtn");
	super.new(name);
endfunction

function void spi_xtn::do_copy(uvm_object rhs);
	
	spi_xtn rhs_;
	
	if(!$cast(rhs_, rhs))
		`uvm_fatal(get_type_name(), "cast of rhs to rhs_ is failed in do copy method")
		
	super.do_copy(rhs);
	miso_i = rhs_.miso_i;
	mosi_o = rhs_.mosi_o;
	ss_o = rhs_.ss_o;
	spi_interrupt_request_o = rhs_.spi_interrupt_request_o;
	
endfunction

function bit spi_xtn::do_compare(uvm_object rhs, uvm_comparer comparer);
	
	spi_xtn rhs_;
	
	if(!$cast(rhs_, rhs)) begin
		`uvm_fatal(get_type_name(), "cast of rhs to rhs_ is failed in do compare method")
		return 0;
	end
	
	return super.do_compare(rhs, comparer) &&
	miso_i == rhs_.miso_i &&
	mosi_o == rhs_.mosi_o &&
	ss_o == rhs_.ss_o &&
	spi_interrupt_request_o == rhs_.spi_interrupt_request_o;
	
endfunction

function void spi_xtn::do_print(uvm_printer printer);
	
	printer.print_field("miso",	this.miso_i,	1,	UVM_DEC);
	printer.print_field("mosi",	this.mosi_o,	1,	UVM_DEC);
	printer.print_field("ss",	this.ss_o,	1,	UVM_DEC);
	printer.print_field("spi_interrupt_request",	this.spi_interrupt_request_o,	1,	UVM_DEC);
	
endfunction