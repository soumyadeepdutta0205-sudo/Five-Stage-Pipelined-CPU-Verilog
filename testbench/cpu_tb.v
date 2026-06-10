module cpu_tb;

reg clk = 0;
reg reset = 1;

cpu uut(clk, reset);

always #5 clk = ~clk;

initial begin
    #10 reset = 0;
    #500 $stop;
end

endmodule