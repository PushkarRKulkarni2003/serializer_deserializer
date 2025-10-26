module ser_new_tb();
    reg clk, reset;
    reg [15:0] par_in;       // number of bits ex. 16
    wire ser_out;
    ser_new dut(clk,reset,par_in,ser_out);
    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end
    initial begin 
        reset=1; par_in=16'b1010111110100000;
        #10 reset=0; par_in=16'b1010111110100000;
        #160 $finish();
    end
endmodule
