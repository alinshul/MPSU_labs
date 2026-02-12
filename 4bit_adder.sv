module fulladder4(
  input  logic [3:0] a_i,
  input  logic [3:0] b_i,
  input  logic       carry_i,
  output logic [3:0] sum_o,
  output logic       carry_o
);
logic a, b, c;


fulladder adder0(
.a_i(a_i[0]),
.b_i(b_i[0]),
.carry_i(carry_i),

.carry_o(a),
.sum_o(sum_o[0])
);


fulladder adder1(
.a_i(a_i[1]),
.b_i(b_i[1]),
.carry_i(a),

.carry_o(b),
.sum_o(sum_o[1])
);

fulladder adder2(
.a_i(a_i[2]),
.b_i(b_i[2]),
.carry_i(b),

.carry_o(c),
.sum_o(sum_o[2])
);

logic carry_o4;
fulladder adder3(
.a_i(a_i[3]),
.b_i(b_i[3]),
.carry_i(c),

.carry_o(carry_o),
.sum_o(sum_o[3])
);



endmodule