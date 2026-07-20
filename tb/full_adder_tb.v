`timescale 1ns / 1ps

module full_adder_tb;

    // Signals
    reg        clk;
    reg        rst_n;
    reg  [3:0] A;
    reg  [3:0] B;
    reg        Cin;
    
    wire [3:0] Sum;
    wire       Cout;

    // Clock Generation
    // 10ns period -> 100MHz clock frequency
    always #5 clk = ~clk;

    // Device Under Test (DUT)
    full_adder uut (
        .clk(clk),
        .rst_n(rst_n),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // Test Sequence
    initial begin
        // Waveform dumping (For VCS/Verdi)
        $fsdbDumpfile("full_adder.fsdb");
        $fsdbDumpvars(0, full_adder_tb);
        
        // Initialize Inputs
        clk   = 0;
        rst_n = 0;
        A     = 4'b0000;
        B     = 4'b0000;
        Cin   = 1'b0;

        // Reset
        #15 rst_n = 1;
        
        // Test Case 1: Simple Addition
        // Wait for next falling edge to align inputs
        @(negedge clk);
        A = 4'b0010; // 2
        B = 4'b0011; // 3
        Cin = 0;
        // Output appears 2 clock cycles later (input reg + output reg)
        repeat(2) @(posedge clk);
        #1; // Sampling margin
        if (Sum !== 4'b0101 || Cout !== 1'b0) $display("ERROR: TC1 Failed");

        // Test Case 2: Maximum Values
        @(negedge clk);
        A = 4'b1111; // 15
        B = 4'b1111; // 15
        Cin = 1;
        repeat(2) @(posedge clk);
        #1;
        if (Sum !== 4'b1111 || Cout !== 1'b1) $display("ERROR: TC2 Failed");

        // Test Case 3: Carry propagation
        @(negedge clk);
        A = 4'b0111; // 7
        B = 4'b0001; // 1
        Cin = 0;
        repeat(2) @(posedge clk);
        #1;
        if (Sum !== 4'b1000 || Cout !== 1'b0) $display("ERROR: TC3 Failed");

        // Finish Simulation
        #50;
        $display("Simulation Completed.");
        $finish;
    end

endmodule
