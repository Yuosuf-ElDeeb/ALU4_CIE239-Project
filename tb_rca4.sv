`timescale 1ns/1ps
module tb_rca4;
  
  logic [3:0] a, b;
  logic cin;
  logic [3:0] s;
  logic cout;
  
  logic [4:0] expected;
  
  int count;
  int errors;
  
  rca4 DUT (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));
  
  initial begin
    count = 0;
    errors = 0;
    for (int i = 0; i < 16; i++) begin
      for (int j = 0; j < 16; j++) begin
        for (int k = 0; k < 2; k++) begin
          count++;
          
          a = i;
          b = j;
          cin = k;
          
          expected = a + b + cin;
          #10;
          
          if ({cout, s} != expected) begin
            errors++;
            $display("FAILED TEST No. %0d", count);
            $display("INPUTS  : a=%b, b=%b, cin=%b", a, b, cin);
            $display("OUTPUTS : s=%b, cout=%b", s, cout);
            $display("EXPECTED: s=%b, cout=%b", expected[3:0], expected[4]);
          end
        end
      end
    end
    $display("Testing completed with %0d Errors. Total tests: %0d", errors, count);
  end
endmodule
