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
            end
            4'b0001: begin // OR
            end
            4'b0010: begin // XOR
            end
            4'b0011: begin // NOT_A
            end
            4'b0100: begin // ADD
            end
            4'b0101: begin // SUB
            end
            4'b0110: begin // INC_A
            end
            4'b0111: begin // NEG_A
            end
            4'b1000: begin // LSL
            end
            4'b1001: begin // LSR
            end
            4'b1010: begin // ASR
            end
            4'b1011: begin // ROL
            end
            4'b1100: begin // EQ
            end
            4'b1101: begin // GT (A > B)?
            end
            default: begin
              exp_R = 4'b0000;
              {exp_Z, exp_V, exp_C, exp_N} = 4'b0000;
            end
          endcase
          
          #10;
          
          if (Result != exp_R || exp_Z != Z || exp_V != V || exp_C != C || exp_N != N) begin
            $display("FAILED TEST No. %0d @ OpCode %0d", count, OpCode);
            $display("INPUTS  : A=%b, B=%b, OpCode=%cin", A, B, OpCode);
            $display("OUTPUTS : Result=%b, Z=%b, V=%b, C=%b, N=%b", Result, Z, V, C, N);
            $display("EXPECTED: Result=%b, Z=%b, V=%b, C=%b, N=%b\n\n", exp_Result, exp_Z, exp_V, exp_C, exp_N);
            errors++;
            #5;
          end
        end
      end
    end
    $display("Testing completed with %0d errors. Total tests: %0d", errors, count);
    $finish;
  end
endmodule
