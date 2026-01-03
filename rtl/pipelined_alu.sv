`timescale 1ns/1ps
module pipelined_alu (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        vld_i,
  input  logic [31:0] a_i,
  input  logic [31:0] b_i,
  input  logic [2:0]  op_i,   // 0:add 1:sub 2:and 3:or 4:xor 5:sll 6:srl 7:sra
  output logic        vld_o,
  output logic [31:0] y_o
);
  // Stage 1 registers
  logic        v1;
  logic [31:0] a1,b1;
  logic [2:0]  op1;

  // Stage 2 registers
  logic        v2;
  logic [31:0] y2;

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      v1 <= 0; a1 <= '0; b1 <= '0; op1 <= '0;
      v2 <= 0; y2 <= '0;
    end else begin
      // stage 1 latch
      v1 <= vld_i;
      a1 <= a_i;
      b1 <= b_i;
      op1 <= op_i;

      // stage 2 compute
      v2 <= v1;
      unique case(op1)
        3'd0: y2 <= a1 + b1;
        3'd1: y2 <= a1 - b1;
        3'd2: y2 <= a1 & b1;
        3'd3: y2 <= a1 | b1;
        3'd4: y2 <= a1 ^ b1;
        3'd5: y2 <= a1 << b1[4:0];
        3'd6: y2 <= a1 >> b1[4:0];
        3'd7: y2 <= $signed(a1) >>> b1[4:0];
        default: y2 <= 32'hDEAD_BEEF;
      endcase
    end
  end

  assign vld_o = v2;
  assign y_o   = y2;
endmodule
