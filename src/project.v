module tt_um_reversible_alu (
  input  wire [7:0] ui_in,
  output wire [7:0] uo_out,
  input  wire [7:0] uio_in,
  output wire [7:0] uio_out,
  output wire [7:0] uio_oe,
  input  wire       ena,
  input  wire       clk,
  input  wire       rst_n
);

  wire A0 = ui_in[0];
  wire A1 = ui_in[1];
  wire B0 = ui_in[2];
  wire B1 = ui_in[3];
  wire OP0 = ui_in[4];
  wire OP1 = ui_in[5];

  reg [2:0] Y;
  reg F;

  always @(*) begin
    Y = 3'b000;
    F = 1'b0;
    case ({OP1, OP0})
      2'b00: Y = {1'b0, A1, A0};
      2'b01: Y = {1'b0, ~A1, ~A0};
      2'b10: Y = {1'b0, (A1 ^ B1), (A0 ^ B0)};
      2'b11: begin Y = {1'b0, B1, B0}; F = 1'b1; end
    endcase
  end

  assign uo_out[0] = Y[0];
  assign uo_out[1] = Y[1];
  assign uo_out[2] = Y[2];
  assign uo_out[3] = F;
  assign uo_out[7:4] = 4'b0000;

  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;

endmodule
