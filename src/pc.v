module pc(
    input clk,
    input reset,
    input [7:0] next_pc,
    output reg [7:0] pc_out
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        pc_out <= 8'b0;
    else
        pc_out <= next_pc;
end

endmodule