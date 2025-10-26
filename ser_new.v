module ser_new(
    input clk,
    input reset,
    input [15:0] par_in,   // number of bits ex. 16
    output reg ser_out
    );
    
reg [3:0] count;          // log2(16)
initial begin 
    ser_out<=0;
    count<=0;
end
always@(negedge clk)
begin
    if(reset==1)
    begin 
        ser_out<=0;
        count<=0;
    end
    else
    begin 
        ser_out=par_in[count];
        count=count+1;
    end
end
endmodule

