module parity_gen_check(
    input  [3:0] A,
    input        mode,      // 0: Even, 1: Odd
    input        parity_in, // Received parity bit for checking
    output       parity_out,// Generated parity bit
    output       error      // Error indication
);

// Parity Generation
assign parity_out = mode ? ~(A[3]^A[2]^A[1]^A[0]) :
                             (A[3]^A[2]^A[1]^A[0]);

// Parity Checking
assign error = mode ? ~(A[3]^A[2]^A[1]^A[0]^parity_in) :
                        (A[3]^A[2]^A[1]^A[0]^parity_in);

endmodule
