module control(
    input [3:0] opcode,
    output reg [2:0] alu_ctrl,
    output reg we,
    output reg use_imm,
    output reg mem_read,
    output reg mem_write
);

always @(*) begin
    alu_ctrl = 3'b000;
    we = 0;
    use_imm = 0;
    mem_read = 0;
    mem_write = 0;

    case(opcode)

        4'b0000: begin 
            alu_ctrl = 3'b000;
            we = 1;
        end

        4'b0001: begin 
            alu_ctrl = 3'b001;
            we = 1;
        end

        4'b0010: begin 
            alu_ctrl = 3'b010;
            we = 1;
        end

        4'b0011: begin 
            alu_ctrl = 3'b011;
            we = 1;
        end

        4'b0100: begin 
            alu_ctrl = 3'b000;
            we = 1;
            use_imm = 1;
        end

        4'b0101: begin
            alu_ctrl = 3'b000;
            we = 1;
            use_imm = 1;
            mem_read = 1;
        end

        4'b0110: begin 
            alu_ctrl = 3'b000;
            use_imm = 1;
            mem_write = 1;
        end

        4'b0111: begin 
            alu_ctrl = 3'b100;
            we = 1;
        end
        4'b1000: begin
            alu_ctrl = 3'b001;   
        end
    endcase
end

endmodule