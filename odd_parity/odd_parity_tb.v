`include "odd_parity.v"

module tb;

reg  [3:0] A;
wire Parity;

// Instantiate the DUT
odd_parity_generator dut (
    .A(A),
    .Parity(Parity)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t A=%b Parity=%b ",
              $time, A, Parity);

    repeat (10) begin
        A = $random;
        #10;
    end

   
end

endmodule
