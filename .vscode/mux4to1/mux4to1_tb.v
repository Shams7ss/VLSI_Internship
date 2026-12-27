
`timescale 1ns/1ps
module mux4to1_tb;
reg [3:0] a;
reg [1:0] sel;
wire y;
mux4to1 uut (
    .a(a),
    .sel(sel),
    .y(y));

initial begin
    $dumpfile("mux4to1.vcd");
    $dumpvars(0, mux4to1_tb);
    $display("Time  a     sel   y");
    $monitor("%0t   %b   %b    %b", $time, a, sel, y);

    a = 4'b0001; sel = 2'b00; #10;
    a = 4'b0010; sel = 2'b01; #10;
    a = 4'b0100; sel = 2'b10; #10;
    a = 4'b1000; sel = 2'b11; #10;
    a = 4'b1111; sel = 2'b00; #10;
    $finish;
end
endmodule
