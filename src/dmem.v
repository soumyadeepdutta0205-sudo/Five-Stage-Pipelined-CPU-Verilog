module dmem(
    input clk,
    input mem_read,
    input mem_write,
    input [15:0] addr,
    input [15:0] wd,
    output reg [15:0] rd
);

reg [15:0] mem [0:15];

initial begin
    mem[0] = 16'd13;
end

always @(posedge clk) begin
    if(mem_write)
        mem[addr[3:0]] <= wd;
end

always @(*) begin
    if(mem_read)
        rd = mem[addr[3:0]];
    else
        rd = 0;
end

endmodule