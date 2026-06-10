module imem(
input [7:0] addr,
output [15:0] instruction
);

reg [15:0] mem [0:7];

initial begin

   
    mem[0] = 16'b0100_000_000_001_101; 

    mem[1] = 16'b0000_001_001_010_000; 

    mem[2] = 16'b0000_010_001_011_000; 

    mem[3] = 16'b0000_011_010_100_000; 

    mem[4] = 16'd0;
    mem[5] = 16'd0;
    mem[6] = 16'd0;
    mem[7] = 16'd0;

end

assign instruction = mem[addr[2:0]];

endmodule