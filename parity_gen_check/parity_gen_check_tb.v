`include "parity_gen_check.v"

module tb;

reg  [3:0] A;
reg        mode;
reg        parity_in;

wire parity_out;
wire error;

// Instantiate the DUT
parity_gen_check dut (
    .A(A),
    .mode(mode),
    .parity_in(parity_in),
    .parity_out(parity_out),
    .error(error)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t mode=%b A=%b parity_in=%b parity_out=%b error=%b",
             $time, mode, A, parity_in,
             parity_out, error);

    // Even parity generation and checking
    mode = 0;
    repeat (5) begin
        {A, parity_in} = $random;
        #10;
    end

    // Odd parity generation and checking
    mode = 1;
    repeat (5) begin
        {A, parity_in} = $random;
        #10;
    end

    
end

endmodule
