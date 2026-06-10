module id_ex(
    input clk,
    input reset,

    input [15:0] rd1_in,
    input [15:0] rd2_in,
    input [15:0] imm_in,

    input [2:0] rd_in,

    input [2:0] alu_ctrl_in,

    input we_in,
    input use_imm_in,
    input mem_read_in,
    input mem_write_in,

    output reg [15:0] rd1_out,
    output reg [15:0] rd2_out,
    output reg [15:0] imm_out,

    output reg [2:0] rd_out,

    output reg [2:0] alu_ctrl_out,

    output reg we_out,
    output reg use_imm_out,
    output reg mem_read_out,
    output reg mem_write_out
);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        rd1_out <= 0;
        rd2_out <= 0;
        imm_out <= 0;
        rd_out <= 0;
        alu_ctrl_out <= 0;

        we_out <= 0;
        use_imm_out <= 0;
        mem_read_out <= 0;
        mem_write_out <= 0;
    end
    else
    begin
        rd1_out <= rd1_in;
        rd2_out <= rd2_in;
        imm_out <= imm_in;
        rd_out <= rd_in;
        alu_ctrl_out <= alu_ctrl_in;

        we_out <= we_in;
        use_imm_out <= use_imm_in;
        mem_read_out <= mem_read_in;
        mem_write_out <= mem_write_in;
    end
end

endmodule