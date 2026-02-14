module synchronous_fifo(clk,rst,wr_en,wdata,full,overflow,rd_en,rdata,empty,underflow);

parameter DEPTH = 16;
parameter WIDTH = 8;
parameter PTR_WIDTH = $clog2(DEPTH);

input clk,rst,wr_en,rd_en;
input [WIDTH-1:0]wdata;
output reg [WIDTH-1:0]rdata;
output reg full,empty,overflow,underflow;

reg [WIDTH-1:0] fifo [DEPTH-1:0];

integer i;

reg[PTR_WIDTH-1:0]wr_ptr,rd_ptr;
reg wr_toggle,rd_toggle;

wire full_next;
wire empty_next;

assign full_next = (wr_ptr == rd_ptr)&&(wr_toggle!=rd_toggle);
assign empty_next = (wr_ptr == rd_ptr)&&(wr_toggle==rd_toggle);


always@(posedge clk)begin
	if(rst) begin
		wr_ptr<=0;
		rd_ptr<=0;
		wr_toggle<=0;
		rd_toggle<=0;
		rdata<=0;
		full<=0;  
		empty<=1;
		overflow<=0;
		underflow<=0;
		for(i=0;i<DEPTH;i=i+1) begin
			fifo[i]<=0;
		end
	end
	else begin
	overflow<=0;
	underflow<=0;

	//WRITE
	if(wr_en==1)begin
		if(full==1) begin
			overflow<=1;
		end	
		else begin
			fifo[wr_ptr]<=wdata;

			if(wr_ptr==DEPTH-1) begin
				wr_ptr<=0;
				wr_tgle <= ~wr_tgle;
			end	
			else begin	
				wr_ptr <= wr_ptr+1;
			end
		end
	end	

	//READ
	if(rd_en==1)begin
		if(empty==1) begin
			underflow<=1;
		end
		else begin
			rdata<=fifo[rd_ptr];

			if(rd_ptr==DEPTH-1)begin
				rd_ptr<=0;
				rd_tgle <= ~rd_tgle;
			end
			else begin
				rd_ptr <= rd_ptr+1;
			end
		end
	end	

	//update status flags
	full<=full_next;
	empty<=empty_next;
	end
end
endmodule


