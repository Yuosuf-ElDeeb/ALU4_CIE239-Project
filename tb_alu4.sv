`timescale 1ns/1ps
module tb_alu4;
  logic [3:0] A, B, OpCode;
  logic [3:0] Result;
  logic Z, V, C, N;
  
  logic [3:0] exp_R;
  logic exp_Z, exp_V, exp_C, exp_N;
  
  int count, errors;
  
  alu4 DUT (.A(A), .B(B), .OpCode(OpCode), .Result(Result), .Z(Z), .V(V), .C(C), .N(N));
  
  initial begin
    count = 0;
    errors = 0;
    for (int op = 0; op < 16; op++) begin
      for (int a = 0; a < 16; a++) begin
        for (int b = 0; b < 16; b++) begin
          count++;
          OpCode = op;
          A = a;
          B = b;
          
          case (OpCode)
            4'b0000: begin // AND
              exp_R = a & b;
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            
            4'b0001: begin // OR
              exp_R = a | b;
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            
            4'b0010: begin // XOR
              exp_R = a ^ b;
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            
            4'b0011: begin // NOT_A
          				exp_R = ~a[3:0];
				      exp_Z = (exp_R ==0);
				      exp_V = 0;
          				exp_C = 0;
				      exp_N = exp_R[3];
            end
            
            4'b0100: begin // ADD
              {exp_C, exp_R} = a + b;
              exp_Z = (exp_R == 0);
              exp_V = (a[3] == b[3]) & (exp_R[3] != a[3]);
              exp_N = exp_R[3];
            end
            
            4'b0101: begin // SUB
              {exp_C, exp_R} = {1'b0, a[3:0]} + {1'b0, ~b[3:0]} + 5'd1;
              exp_Z = (exp_R == 0);
              exp_V = (a[3] != b[3]) & (exp_R[3] != a[3]);
              exp_N = exp_R[3];
            end
            
            4'b0110: begin // INC_A
              {exp_C, exp_R[3:0]} = a + 1;
              exp_Z = (exp_R == 0);
              exp_V = (a == 4'b0111);
              exp_N = exp_R[3];
            end
            
            4'b0111: begin // NEG_A
              {exp_C, exp_R} = {1'b0, ~a[3:0]} + 5'd1;
              exp_Z = (exp_R == 0);
              exp_V = (a == 4'b1000);
              exp_N = exp_R[3];
            end
            
            4'b1000: begin // LSL
              {exp_C, exp_R} = a << 1;
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_N = exp_R[3];
            end
            
            4'b1001: begin // LSR
              exp_R = a >> 1;
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            
            4'b1010: begin // ASR
              exp_R = {a[3], a[3:1]};
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            4'b1011: begin // ROL
              exp_R = {a[2:0], a[3]};
              exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = exp_R[3];
            end
            
            4'b1100: begin // EQ
				      exp_R = (a == b);
				      exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = 0;
            end
            
            4'b1101: begin // GT (A > B)?
				      exp_R = (a > b);
				      exp_Z = (exp_R == 0);
              exp_V = 0;
              exp_C = 0;
              exp_N = 0;
            end
            default: begin
              exp_R = 4'b0000;
              {exp_Z, exp_V, exp_C, exp_N} = 4'b0000;
            end
          endcase
          
          if (Result != exp_R || exp_Z != Z || exp_V != V || exp_C != C || exp_N != N) begin
            $display("FAILED TEST No. %0d @ OpCode %0d (%b)", count, OpCode, OpCode);
            $display("INPUTS  : A=%b, B=%b, OpCode=%b", A, B, OpCode);
            $display("OUTPUTS : Result=%b, Z=%b, V=%b, C=%b, N=%b", Result, Z, V, C, N);
            $display("EXPECTED: Result=%b, Z=%b, V=%b, C=%b, N=%b\n\n", exp_R, exp_Z, exp_V, exp_C, exp_N);
            errors++;
            #10;
          end
        end
      end
    end
    $display("Testing completed with %0d errors. Total tests: %0d", errors, count);
  end
endmodule
