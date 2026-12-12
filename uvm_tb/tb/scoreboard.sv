class scoreboard extends uvm_scoreboard;
	
	`uvm_component_utils(scoreboard)
	
	apb_xtn apb_data;
	spi_xtn spi_data;
	
	logic [7:0] ref_data [4:0];
	
	int apb_wr_xtns_in;
	int apb_rd_xtns_in;
	int apb_xtns_dropped;
	
	uvm_tlm_analysis_fifo #(apb_xtn) apb_fifo;
	uvm_tlm_analysis_fifo #(spi_xtn) spi_fifo;
	
	extern function new(string name = "scoreboard", uvm_component parent);
	//extern function void apb_write(apb_xtn wd);
	//extern function bit apb_read(apb_xtn rd);
	//extern task run_phase(uvm_phase phase);
	
endclass

function scoreboard::new(string name = "scoreboard", uvm_component parent);
	super.new(name, parent);
	apb_fifo = new("apb_fifo", this);
	spi_fifo = new("spi_fifo", this);
endfunction
/*
function void scoreboard::apb_write(apb_xtn wd);
	if(PWRITE_i) begin
		if(PREADY_o) begin
			ref_data[wd.PADDR_i] = wd.PWDATA_i;
		
			`uvm_info(get_type_name(), $sformatf("APB write transaction from APB UVC \n %s", wd.sprint()), UVM_HIGH)
		
			apb_wr_xtns_in++;
		end
	end
endfunction

function bit scoreboard::apb_read(ref apb_xtn rd);
	
	if(!rd.PWRITE_i) begin
		`uvm_info(get_type_name(), $sformatf("APB read transaction from APB UVC \n %s", rd.sprint()), UVM_HIGH)
		
		if(ref_data.exists(rd.PADDR_i)) begin
		
			rd.PRDATA_i = ref_data[rd.PADDR_i];
			
			apb_rd_xtns_in++;
			return(1);
		end
		
		else begin
			apb_xtns_dropped++;
			
			rd.PRDATA_i = 0;
			
			`uvm_info(get_type_name(), $sformatf("No data is written in the address = %d \n %s", rd.PADDR_i, wd.sprint()), UVM_HIGH)
			return(0);
		end
	end
endfunction

task scoreboard::run_phase(uvm_phase phase);
	fork begin
		forever begin
			apb_fifo.get(rd_data);
			check_data(rd_data);
		end
	end
	begin
		forever begin
			apb_fifo.get(wd_data);
		end
	end
	join
endtask
*/