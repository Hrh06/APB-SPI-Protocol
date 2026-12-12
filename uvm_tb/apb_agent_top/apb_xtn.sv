`define SPI_APB_ADDR_WIDTH 3
`define SPI_APB_DATA_WIDTH 8
class apb_xtn extends uvm_sequence_item;
	`uvm_object_utils(apb_xtn)
	
	bit PRESET_n;
	rand bit PWRITE_i;
	bit PSEL_i;
	bit PENABLE_i;
	bit PREADY_o;
	bit PSLVERR_o;
	
	rand logic [`SPI_APB_ADDR_WIDTH-1:0] PADDR_i;
	rand logic [`SPI_APB_DATA_WIDTH-1:0] PWDATA_i;
	logic [`SPI_APB_DATA_WIDTH-1:0] PRDATA_o; 
	
	constraint valid_addr{
		if(PWRITE_i)
			PADDR_i inside{[0:2], 5};
		else
			PADDR_i inside{[0:3], 5};}
		
	extern function new(string name = "apb_xtn");
	extern function void do_copy(uvm_object rhs);
	extern function bit do_compare(uvm_object rhs, uvm_comparer comparer);
	extern function void do_print(uvm_printer printer);
	
endclass

function apb_xtn::new(string name = "apb_xtn");
	super.new(name);
endfunction

function void apb_xtn::do_copy(uvm_object rhs);
	apb_xtn rhs_;
	
	if(!$cast(rhs_, rhs))
		`uvm_fatal(get_type_name(), "cast of rhs to rhs_ is failed in do copy method")
		
	super.do_copy(rhs);
	PRESET_n = rhs_.PRESET_n;
	PWRITE_i = rhs_.PWRITE_i;
	PSEL_i = rhs_.PSEL_i;
	PENABLE_i = rhs_.PENABLE_i;
	PREADY_o = rhs_.PREADY_o;
	PSLVERR_o = rhs_.PSLVERR_o;
	PADDR_i = rhs_.PADDR_i;
	PWDATA_i = rhs_.PWDATA_i;
	PRDATA_o = rhs_.PRDATA_o;
endfunction

function bit apb_xtn::do_compare(uvm_object rhs, uvm_comparer comparer);
	apb_xtn rhs_;
	
	if(!$cast(rhs_, rhs)) begin
		`uvm_fatal(get_type_name(), "cast of rhs to rhs_ is failed in do compare method")
		return 0;
	end
	return super.do_compare(rhs, comparer) &&
	PRESET_n == rhs_.PRESET_n &&
	PWRITE_i == rhs_.PWRITE_i &&
	PSEL_i == rhs_.PSEL_i &&
	PENABLE_i == rhs_.PENABLE_i &&
	PREADY_o == rhs_.PREADY_o &&
	PSLVERR_o == rhs_.PSLVERR_o &&
	PADDR_i == rhs_.PADDR_i &&
	PWDATA_i == rhs_.PWDATA_i &&
	PRDATA_o == rhs_.PRDATA_o;
endfunction

function void apb_xtn::do_print(uvm_printer printer);
	super.do_print(printer);
	
	printer.print_field("PRESET",	this.PRESET_n,	1,	UVM_DEC);
	printer.print_field("PWRITE",	this.PWRITE_i,	1,	UVM_DEC);
	printer.print_field("PSEL",	this.PSEL_i,	1,	UVM_DEC);
	printer.print_field("PENABLE",	this.PENABLE_i,	1,	UVM_DEC);
	printer.print_field("PREADY",	this.PREADY_o,	1,	UVM_DEC);
	printer.print_field("PSLVERR",	this.PSLVERR_o,	1,	UVM_DEC);
	printer.print_field("PADDR",	this.PADDR_i,	4,	UVM_DEC);
	printer.print_field("PWDATA",	this.PWDATA_i,	8,	UVM_DEC);
	printer.print_field("PRDATA",	this.PRDATA_o,	8,	UVM_DEC);
endfunction