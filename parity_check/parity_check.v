module even_parity_checker(
    input [3:0] A,
    input Parity,
    output Error
);

assign Error = A[3] ^ A[2] ^ A[1] ^ A[0] ^ Parity;

endmodule
