`timescale 1ns/1ps
module alu_top (
  input  logic [1:0] KEY,
  input  logic [3:0] SW,
  output logic [7:0] LED
);
  logic [3:0] a, b, oc;
  logic [1:0] count;
  logic [3:0] result;
  logic       z, v, c, n;

  alu4 ALU4 (.A(a), .B(b), .OpCode(oc),
             .Result(result), .Z(z), .V(v), .C(c), .N(n));

  always_ff @(negedge KEY[0] or negedge KEY[1]) begin
    if (!KEY[1]) begin
      a     <= '0;
      b     <= '0;
      oc    <= '0;
      count <= '0;
    end else begin
      case (count)
        2'b00:   begin a  <= SW; count <= 2'b01; end
        2'b01:   begin b  <= SW; count <= 2'b10; end
        2'b10:   begin oc <= SW; count <= 2'b11; end
        default: begin a <= '0; b <= '0; oc <= '0; count <= 2'b00; end
      endcase
    end
  end

  always_comb begin
    case (count)
      2'b00:   LED = 8'b0000_0000;       // waiting for A
      2'b01:   LED = {4'b0000, a};       // A entered
      2'b10:   LED = {4'b0100, b};       // B entered
      default: LED = {z, v, c, n, result}; // opcode entered: show result + flags
    endcase
  end
endmodule
