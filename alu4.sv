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
  // DO NOT USE THESE VARIABLES
  logic [3:0] rca_A, rca_B, rca_R;
  logic rca_cin, rca_cout;
  // If you need extra variables for your task create new ones,
  // these are reserved for the ADD SUB INC_A NEG_A multiplixer
  rca4 RCA (.a(rca_A), .b(rca_B), .cin(rca_cin), .s(rca_R), .cout(rca_cout));
  
  always_comb begin
    case (OpCode)
      4'b0000: begin // AND
        Result = A & B;
        Z = (Result == 4'b0000)? 1:0;
        V = 0;
        C = 0;
        N = Result[3];
      end
      
      4'b0001: begin // OR
        Result = A | B;
        Z = (Result == 4'b0000)? 1:0;
        V = 0;
        C = 0;
        N = Result[3];
      end
      
      4'b0010: begin // XOR
        Result = A ^ B;
        Z = (Result == 4'b0000) ? 1 : 0;
        V = 0;
        C = 0;
        N = Result[3];
	    end
      
      4'b0011: begin // NOT_A
        Result = ~A;
        Z = (Result == 4'b0000) ? 1 : 0;
        N = Result[3];
        C = 0;
        V = 0;
      end
      
      4'b0100, 4'b0101, 4'b0110, 4'b0111: begin // ADD SUB INC_A NEG_A
        case (OpCode[1:0])
          2'b00: begin // ADD
            rca_A = A;
            rca_B = B;
            rca_cin = 0;
          end
          2'b01: begin // SUB
            rca_A = A;
            rca_B = ~B;
            rca_cin = 1;
          end
          2'b10: begin // INC_A
            rca_A = A;
            rca_B = 4'b0000;
            rca_cin = 1;
          end
          2'b11: begin // NEG_A
            rca_A = ~A;
            rca_B = 4'b0000;
            rca_cin = 1;
          end
        endcase
        Result = rca_R;
        Z = (Result == 4'b0000);
        V = (rca_A[3] == rca_B[3]) & (rca_A[3] != Result[3]);
        C = rca_cout;
        N = Result[3];
      end
      
      4'b1000: begin // LSL
        Result = A << 1;
        Z = (Result == 4'b0000)? 1:0;
        N = Result[3];
        C = 0;
        V = 0;
      end
      
      4'b1001: begin // LSR
        Result = A >> 1;
        Z = (Result == 4'b0000)? 1:0;
        N = Result[3];
        C = A[3];
        V = 0;
      end
      
      4'b1010: begin // ASR
		    Result = {A[3], A[3:1]};
        Z = (Result == 4'b0000) ? 1 : 0;
        V = 0;
        C = 0;
        N = Result[3];
      end
      
      4'b1011: begin // ROL
		    Result = {A[2:0], A[3]};
        Z = (Result == 4'b0000) ? 1 : 0;
        V = 0;
        C = 0;
        N = Result[3];
      end
      
      4'b1100: begin // EQ
        Result = (A == B) ? 1 : 0;
        Z = (Result == 4'b0000) ? 1 : 0;
        N = 0;
        C = 0;
        V = 0;
      end
      
      4'b1101: begin // GT (A > B)?
		    Result = (A > B) ? 1 : 0;
        Z = (Result == 4'b0000) ? 1 : 0;
        N = 0;
        C = 0;
        V = 0;
      end
      default: begin
        Result = 4'b0000;
        {Z, V, C, N} = 4'b0000;
      end
    endcase
  end
endmodule
