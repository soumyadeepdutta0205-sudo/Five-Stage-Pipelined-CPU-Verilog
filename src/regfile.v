module regfile(
    input clk,
    input we,
    input [2:0] ra1, ra2, wa,
    input [15:0] wd,
    output [15:0] rd1, rd2
);

reg [15:0] regs [0:7];
integer i;

initial begin
    for(i=0;i<8;i=i+1)
        regs[i] = i;
end

assign rd1 = regs[ra1];
assign rd2 = regs[ra2];

always @(posedge clk) begin
    if(we)
        regs[wa] <= wd;
end

wire [15:0] debug_r0 = regs[0];
wire [15:0] debug_r1 = regs[1];
wire [15:0] debug_r2 = regs[2];
wire [15:0] debug_r3 = regs[3];
wire [15:0] debug_r4 = regs[4];

endmodule