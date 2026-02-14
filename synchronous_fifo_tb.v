`include"synchronous_fifo.v"
module top;

parameter DEPTH = 16;
parameter WIDTH = 8;
parameter PTR_WIDTH = $clog2(DEPTH);

reg clk,rst,wr_en,rd_en;
reg [WIDTH-1:0]wdata;
wire [WIDTH-1:0]rdata;
wire full,empty,overflow,underflow;

synchronous_fifo #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dut (
										.clk(clk),
										.rst(rst),
										.wr_en(wr_en),
										.wdata(wdata),
										.full(full),
										.overflow(overflow),
										.rd_en(rd_en),
										.rdata(rdata),
										.empty(empty),
										.underflow(underflow));

integer i;

//Clock Generation
initial begin
clk=0;
forever #5 clk=~clk;
end
				
initial begin
reset();
write();
read();
#2000;
$finish();
end

task reset();
		begin 	
			rst = 1;
			wr_en =0;
			rd_en =0;
			wdata =0;
			repeat(2) @(posedge clk);
			rst =0;
		end
	endtask


task write();
begin
for(i=0;i<DEPTH;i=i+1)begin
	@(posedge clk);
	wr_en=1;
	wdata=$random();
	end
	@(posedge clk);
	wr_en=0;
	wdata=0;
end	
endtask

task read();
begin
	for(i=0;i<DEPTH;i=i+1)begin
	@(posedge clk);
	rd_en=1;
	end
	@(posedge clk);
	rd_en=0;
end	
endtask
endmodule




