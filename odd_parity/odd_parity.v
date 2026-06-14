module odd_parity_generator(
    input  [3:0] A,
    output Parity
);

assign Parity = ~(A[3] ^ A[2] ^ A[1] ^ A[0]);

endmodule
