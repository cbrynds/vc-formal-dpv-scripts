module rca # (parameter N=4) (
    input logic [N-1:0] x,
    input logic [N-1:0] y,
    output logic [N-1:0] sum,
    output logic cout
);

logic [N:0] carry;

genvar i;
generate
    for (i = 0; i < N; i++) begin: rca_gen
        fadder fadder_inst(
            .x(x[i]),
            .y(y[i]),
            .cin(carry[i]),
            .sum(sum[i]),
            .cout(carry[i+1])
        );
    end
endgenerate

assign carry[0] = 1'b0;
assign cout = carry[N];

endmodule // rca