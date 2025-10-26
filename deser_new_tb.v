module deser_new_tb();

    reg clk, reset;
    reg ser_in;      // number of bits ex. 16
    wire [15:0] par_out;
    deser_new dut(clk,reset,ser_in,par_out);
    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end
    initial begin 
        reset=1; ser_in=1'b0;
        #10 reset=0; ser_in=1'b0;
        #10 ser_in=1'b0;
        #10 ser_in=1'b0;
        #10 ser_in=1'b0;
        #10 ser_in=1'b0;
        #10 ser_in=1'b1;
        #10 ser_in=1'b0;
        #10 ser_in=1'b1;
        #10 ser_in=1'b1;
        #10 ser_in=1'b1;
        #10 ser_in=1'b1;
        #10 ser_in=1'b1;
        #10 ser_in=1'b0;
        #10 ser_in=1'b1;
        #10 ser_in=1'b0;
        #10 ser_in=1'b1;
        #10 $finish();
    end
endmodule

