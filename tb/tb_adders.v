`timescale 1ns / 1ps

module tb_adders;

reg [63:0] x_in, y_in;
reg cin_in;

wire [7:0] s_rca8, s_cla8, s_pref8;
wire c_rca8, c_cla8, c_pref8;

wire [15:0] s_rca16, s_cla16, s_pref16;
wire c_rca16, c_cla16, c_pref16;

wire [31:0] s_rca32, s_cla32, s_pref32;
wire c_rca32, c_cla32, c_pref32;

wire [63:0] s_rca64, s_cla64, s_pref64;
wire c_rca64, c_cla64, c_pref64;


RCA          #(.N(8))  rca8     (.x(x_in[7:0]),  .y(y_in[7:0]),  .Cin(cin_in), .s(s_rca8),  .Cout(c_rca8));
cla_Nbit     #(.N(8))  cla8     (.x(x_in[7:0]),  .y(y_in[7:0]),  .Cin(cin_in), .s(s_cla8),  .Cout(c_cla8));
prefix_adder #(.N(8))  pref8    (.x(x_in[7:0]),  .y(y_in[7:0]),  .Cin(cin_in), .s(s_pref8), .Cout(c_pref8));

RCA          #(.N(16)) rca16    (.x(x_in[15:0]), .y(y_in[15:0]), .Cin(cin_in), .s(s_rca16), .Cout(c_rca16));
cla_Nbit     #(.N(16)) cla16    (.x(x_in[15:0]), .y(y_in[15:0]), .Cin(cin_in), .s(s_cla16), .Cout(c_cla16));
prefix_adder #(.N(16)) pref16   (.x(x_in[15:0]), .y(y_in[15:0]), .Cin(cin_in), .s(s_pref16),.Cout(c_pref16));

RCA          #(.N(32)) rca32    (.x(x_in[31:0]), .y(y_in[31:0]), .Cin(cin_in), .s(s_rca32), .Cout(c_rca32));
cla_Nbit     #(.N(32)) cla32    (.x(x_in[31:0]), .y(y_in[31:0]), .Cin(cin_in), .s(s_cla32), .Cout(c_cla32));
prefix_adder #(.N(32)) pref32   (.x(x_in[31:0]), .y(y_in[31:0]), .Cin(cin_in), .s(s_pref32),.Cout(c_pref32));

RCA          #(.N(64)) rca64    (.x(x_in[63:0]), .y(y_in[63:0]), .Cin(cin_in), .s(s_rca64), .Cout(c_rca64));
cla_Nbit     #(.N(64)) cla64    (.x(x_in[63:0]), .y(y_in[63:0]), .Cin(cin_in), .s(s_cla64), .Cout(c_cla64));
prefix_adder #(.N(64)) pref64   (.x(x_in[63:0]), .y(y_in[63:0]), .Cin(cin_in), .s(s_pref64),.Cout(c_pref64));

initial begin
    x_in = 0; y_in = 0; cin_in = 0; #10;
    x_in = 1; y_in = 1; cin_in = 0; #10;
    x_in = 8'hFF; y_in = 1; cin_in = 0; #10;
    x_in = 8'hA5; y_in = 8'h3C; cin_in = 1; #10;

    x_in = 0; y_in = 0; cin_in = 0; #10;
    x_in = 1; y_in = 1; cin_in = 0; #10;
    x_in = 16'hFFFF; y_in = 1; cin_in = 0; #10;
    x_in = 16'hA5A5; y_in = 16'h3C3C; cin_in = 1; #10;

    x_in = 0; y_in = 0; cin_in = 0; #10;
    x_in = 1; y_in = 1; cin_in = 0; #10;
    x_in = 32'hFFFFFFFF; y_in = 1; cin_in = 0; #10;
    x_in = 32'hA5A5A5A5; y_in = 32'h3C3C3C3C; cin_in = 1; #10;

    x_in = 0; y_in = 0; cin_in = 0; #10;
    x_in = 1; y_in = 1; cin_in = 0; #10;
    x_in = 64'hFFFFFFFFFFFFFFFF; y_in = 1; cin_in = 0; #10;
    x_in = 64'hA5A5A5A5A5A5A5A5; y_in = 64'h3C3C3C3C3C3C3C3C; cin_in = 1; #10;
end

endmodule



