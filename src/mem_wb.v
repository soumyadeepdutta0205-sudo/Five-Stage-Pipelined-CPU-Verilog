module mem_wb(
    input clk,
    input reset,

    input [15:0] data_in,
    input [2:0] rd_in,
    input we_in,

    output reg [15:0] data_out,
    output reg [2:0] rd_out,
    output reg we_out
);

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        data_out <= 0;
        rd_out <= 0;
        we_out <= 0;
    end
    else
    begin
        data_out <= data_in;
        rd_out <= rd_in;
        we_out <= we_in;
    end
end

endmodule