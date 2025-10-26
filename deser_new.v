module deser_new(
    input clk,
    input reset,
    input ser_in,
    output reg [15:0] par_out   // number of bits ex. 16
    );
    
reg [3:0] count;          // log2(16)
initial begin 
    par_out<=1'b0;
    count<=0;
end
always@(negedge clk)
begin
    if(reset==1)
    begin 
        par_out<=1'b0;
        count<=0;
    end
    else
    begin 
        par_out[count]=ser_in;
        count=count+1;
    end
end
endmodule