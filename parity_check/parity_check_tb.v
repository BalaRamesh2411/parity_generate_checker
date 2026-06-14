`include "parity_check.v"

module tb;

reg  [3:0] A;
reg        Parity;
wire       Error;

// Instantiate the DUT
even_parity_checker dut (
    .A(A),
    .Parity(Parity),
    .Error(Error)
);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t A=%b Parity=%b Error=%b",
              $time, A, Parity, Error);

   repeat (10) begin
        {A, Parity} = $random;
        #10;
    end
 
end

endmodule
