// NOTE1: Please make sure to read the project rubric carefully before starting and
//        Refer to it before implementing any changes.
// NOTE2: All 4 flags must be updates for each operations,
//        those that are not listed must be 0.
// NOTE3: Please wirte a comment for any complicated or unclear code you write.
// NOTE4: Make sure to understand the whole code and testbench as
//        discussions will be carried and graded individually.
`timescale 1ns/1ps
module alu4 (input  logic [3:0] A, B, OpCode,
             output logic [3:0] Result,
             output logic Z, V, C, N);
  
  logic [3:0] X, Y, answer;
  logic c1, c2;
  
  always_comb begin
    unique case (OpCode)
      4'b0000: begin
        // AND
        Result = A & B;
        Z = (Result == 4'b0000)? 1:0;
        N = Result[3];
        C = 0;
        V = 0;
      end
      4'b0001: begin
        // OR
      end
      4'b0010: begin
        // XOR
      end
      4'b0011: begin
        // NOT A
      end
      4'b0100: begin
        // ADD
      end
      4'b0101: begin
        // SUB
      end
      4'b0110: begin
        // INC A
      end
      4'b0111: begin
        // NEG A
      end
      4'b1000: begin
        // LSL
        Result = A << 1;
        Z = (Result == 4'b0000)? 1:0;
        N = Result[3];
        C = 0;
        V = 0;
      end
      4'b1001: begin
        // LSR
        Result = A >> 1;
        Z = (Result == 4'b0000)? 1:0;
        N = Result[3];
        C = A[3];
        V = 0;
      end
      4'b1010: begin
        // ASR
      end
      4'b1011: begin
        // ROL
      end
      4'b1100: begin
        // EQ
      end
      4'b1101: begin
        // GT (A > B)?
      end
      default: begin
        Result = 4'b0000;
        {Z, V, C, N} = 4'b0000;
      end
    endcase
  end
endmodule
