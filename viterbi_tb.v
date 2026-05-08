`timescale 1ns / 1ps

module tb_viterbi_encoder;

    reg clk;
    reg rst;
    reg data_in;
    wire encoded_bit1;
    wire encoded_bit2;

    viterbi_encoder dut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .encoded_bit1(encoded_bit1),
        .encoded_bit2(encoded_bit2)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    initial begin
    
        rst = 1;
        data_in = 0;

        #10;
        rst = 0; 

        #10 data_in = 1; // Input 1
        #10 data_in = 0; // Input 0
        #10 data_in = 1; // Input 1
        #10 data_in = 1; // Input 1
        #10 data_in = 0; // Input 0
        #10 data_in = 1; // Input 1

        #50;

        $finish;
    end

    initial begin
        $monitor("Time = %0t | rst = %b | data_in = %b | encoded_bit1 = %b | encoded_bit2 = %b", 
                 $time, rst, data_in, encoded_bit1, encoded_bit2);
    end
endmodule
