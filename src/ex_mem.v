module ex_mem(
    input clk,
    input reset,

    input [15:0] alu_result_in,
    input [15:0] rd2_in,

    input [2:0] rd_in,

    input we_in,
    input mem_read_in,
    input mem_write_in,

    output reg [15:0] alu_result_out,
    output reg [15:0] rd2_out,

    output reg [2:0] rd_out,

    output reg we_out,
    output reg mem_read_out,
    output reg mem_write_out
);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        alu_result_out <= 0;
        rd2_out <= 0;
        rd_out <= 0;

        we_out <= 0;
        mem_read_out <= 0;
        mem_write_out <= 0;
    end
    else
    begin
        alu_result_out <= alu_result_in;
        rd2_out <= rd2_in;
        rd_out <= rd_in;

        we_out <= we_in;
        mem_read_out <= mem_read_in;
        mem_write_out <= mem_write_in;
    end
end

endmodule