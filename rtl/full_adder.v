`timescale 1ns / 1ps

module full_adder (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output reg  [3:0] Sum,
    output reg        Cout
);

    // Internal registers for inputs
    reg [3:0] A_reg;
    reg [3:0] B_reg;
    reg       Cin_reg;

    // Internal wires for combinational logic
    wire [4:0] add_result;

    // Input Registration
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            A_reg   <= 4'b0000;
            B_reg   <= 4'b0000;
            Cin_reg <= 1'b0;
        end else begin
            A_reg   <= A;
            B_reg   <= B;
            Cin_reg <= Cin;
        end
    end

    // Combinational Addition
    // We use a simple '+' operator, allowing Design Compiler to choose the best adder architecture.
    assign add_result = {1'b0, A_reg} + {1'b0, B_reg} + {4'b0000, Cin_reg};

    // Output Registration
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Sum  <= 4'b0000;
            Cout <= 1'b0;
        end else begin
            Sum  <= add_result[3:0];
            Cout <= add_result[4];
        end
    end

endmodule
