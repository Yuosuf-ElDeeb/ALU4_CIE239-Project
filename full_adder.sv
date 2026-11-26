`timescale 1ns/1ps
module full_adder (input  logic a, b, cin,
                   output logic s, cout);
  logic s1, c1, c2;
  half_adder ha1 (.a(a) , .b(b)  , .s(s1), .c(c1));
  half_adder ha2 (.a(c1), .b(cin), .s(s) , .c(c2));
  assign cout = c1 | c2;
endmodule
