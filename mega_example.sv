module mega_example(
input logic A, B, C, D, E, F,
output logic G, H
);
logic ea;
logic fb;
example ex1(
.a(A),
.b(B),
.c(C), 
.d(D),
.e(ea), 
.f(fb)
);

example ex2(
.a(~ea),
.b(fb),
.c(E), 
.d(E & F),
.e(G), 
.f(H)
);
endmodule