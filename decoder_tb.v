`timescale 1ns / 1ps

module decoder_2to4_tb;

reg [1:0] in;
reg en;
wire [3:0] out;

// Instantiate the decoder
decoder_2to4 uut (
    .in(in),
    .en(en),
    .out(out)
);

initial begin
    $display("Time\tEN\tIN\tOUT");
    $monitor("%0t\t%b\t%b\t%b", $time, en, in, out);

    en = 0;
    in = 2'b00;
    #10;

    en = 1;
    in = 2'b00;
    #10;

    in = 2'b01;
    #10;

    in = 2'b10;
    #10;

    in = 2'b11;
    #10;

    en = 0;
    #10;

    $finish;
end

endmodule
