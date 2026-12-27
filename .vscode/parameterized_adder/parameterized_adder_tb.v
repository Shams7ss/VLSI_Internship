
`timescale 1ns/1ps
module parameterized_adder_tb;
reg [3:0] A4, B4;
reg Cin4;
wire [3:0] Sum4;
wire Cout4;
reg [7:0] A8, B8;
reg Cin8;
wire [7:0] Sum8;
wire Cout8;

parameterized_adder #(4) ADDER4 (.A(A4),.B(B4),.Cin(Cin4),.Sum(Sum4),.Cout(Cout4));
parameterized_adder #(8) ADDER8 (.A(A8),.B(B8),.Cin(Cin8),.Sum(Sum8),.Cout(Cout8));
initial begin

    $dumpfile("parameterized_adder.vcd");
    $dumpvars(0, parameterized_adder_tb);
    $display("4-BIT ADDER");
    $monitor("A4=%b B4=%b Cin4=%b | Cout4=%b Sum4=%b || A8=%b B8=%b Cin8=%b | Cout8=%b Sum8=%b",
    A4, B4, Cin4, Cout4, Sum4, A8, B8, Cin8, Cout8, Sum8);
    A4=9; B4=6; Cin4=0;
    A8=100; B8=50; Cin8=0; #10;

    A4=15; B4=1; Cin4=0;
    A8=255; B8=1; Cin8=0; #10;

    A4=7; B4=8; Cin4=0;
    A8=170; B8=85; Cin8=1; #10;

    A4=10; B4=5; Cin4=1;
    A8=120; B8=30; Cin8=1; #10;
    $finish;
end
endmodule
