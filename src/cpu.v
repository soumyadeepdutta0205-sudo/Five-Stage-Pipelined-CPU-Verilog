module cpu(
    input clk,
    input reset,

    output [7:0] debug_pc,
    output [15:0] debug_instr,
    output [31:0] debug_cycles,
    output [31:0] debug_instrs,
    output [31:0] debug_cpi,
    output [31:0] debug_stalls,
    output [31:0] debug_branches,
    output [31:0] debug_flushes
);

wire [7:0] pc_out, next_pc;
wire [15:0] instruction;
wire stall;
wire branch_taken;
wire [7:0] branch_target;

pc pc_inst(clk, reset, next_pc, pc_out);
imem imem_inst(pc_out, instruction);

assign next_pc =
    branch_taken ? branch_target :
    stall ? pc_out :
    (pc_out + 1);

reg [15:0] IF_ID_instr;

wire [3:0] opcode = IF_ID_instr[15:12];
wire [2:0] rs1 = IF_ID_instr[11:9];
wire [2:0] rs2 = IF_ID_instr[8:6];
wire [2:0] rd  = IF_ID_instr[5:3];
wire [5:0] imm = IF_ID_instr[5:0];

wire [15:0] rd1, rd2;

wire [2:0] alu_ctrl;
wire we, use_imm, mem_read, mem_write;

control ctrl(opcode, alu_ctrl, we, use_imm, mem_read, mem_write);

reg [15:0] MEM_WB_data;
reg [2:0] MEM_WB_rd;
reg MEM_WB_we;

reg [31:0] cycle_count;
reg [31:0] instruction_count;
reg [31:0] stall_count;
reg [31:0] branch_count;
reg [31:0] flush_count;

wire [31:0] cpi_x100;

assign cpi_x100 =
    (instruction_count != 0) ?
    ((cycle_count * 100) / instruction_count) :
    0;

regfile rf(
clk,
MEM_WB_we,
rs1,
rs2,
MEM_WB_rd,
MEM_WB_data,
rd1,
rd2
);

reg [15:0] ID_EX_rd1, ID_EX_rd2;
reg [5:0] ID_EX_imm;

reg [2:0] ID_EX_rs1;
reg [2:0] ID_EX_rs2;
reg [2:0] ID_EX_rd;

reg [2:0] ID_EX_alu_ctrl;

reg ID_EX_we;
reg ID_EX_use_imm;
reg ID_EX_mem_read;
reg ID_EX_mem_write;

wire [15:0] imm_ext;
assign imm_ext = {{10{ID_EX_imm[5]}}, ID_EX_imm};

reg [15:0] EX_MEM_result;
reg [15:0] EX_MEM_rd2;
reg [2:0] EX_MEM_rd;

reg EX_MEM_we;
reg EX_MEM_mem_read;
reg EX_MEM_mem_write;

wire [15:0] forward_a;
wire [15:0] forward_b;

assign forward_a =
(EX_MEM_we && (EX_MEM_rd != 0) &&
(EX_MEM_rd == ID_EX_rs1))
? EX_MEM_result :
(MEM_WB_we && (MEM_WB_rd != 0) &&
(MEM_WB_rd == ID_EX_rs1))
? MEM_WB_data :
ID_EX_rd1;

assign forward_b =
(EX_MEM_we && (EX_MEM_rd != 0) &&
(EX_MEM_rd == ID_EX_rs2))
? EX_MEM_result :
(MEM_WB_we && (MEM_WB_rd != 0) &&
(MEM_WB_rd == ID_EX_rs2))
? MEM_WB_data :
ID_EX_rd2;

wire [15:0] alu_b;
assign alu_b = ID_EX_use_imm ? imm_ext : forward_b;

wire [15:0] alu_result;

assign branch_taken =
    (opcode == 4'b1000) &&
    (rd1 == rd2);

assign branch_target =
    pc_out + {{2{imm[5]}}, imm};

wire branch_cmp;
assign branch_cmp = (rd1 == rd2);

alu alu_inst(
forward_a,
alu_b,
ID_EX_alu_ctrl,
alu_result
);

wire [15:0] mem_out;

assign stall =
    ID_EX_mem_read &&
    (
        ((ID_EX_rd == rs1) && (rs1 != 0)) ||
        ((ID_EX_rd == rs2) && (rs2 != 0))
    );

dmem dmem_inst(
clk,
EX_MEM_mem_read,
EX_MEM_mem_write,
EX_MEM_result,
EX_MEM_rd2,
mem_out
);

always @(posedge clk or posedge reset)
begin
if(reset)
begin
IF_ID_instr <= 0;

    ID_EX_rd1 <= 0;
    ID_EX_rd2 <= 0;
    ID_EX_imm <= 0;

    ID_EX_rs1 <= 0;
    ID_EX_rs2 <= 0;
    ID_EX_rd <= 0;

    ID_EX_alu_ctrl <= 0;

    ID_EX_we <= 0;
    ID_EX_use_imm <= 0;
    ID_EX_mem_read <= 0;
    ID_EX_mem_write <= 0;

    EX_MEM_result <= 0;
    EX_MEM_rd2 <= 0;
    EX_MEM_rd <= 0;

    EX_MEM_we <= 0;
    EX_MEM_mem_read <= 0;
    EX_MEM_mem_write <= 0;

    MEM_WB_data <= 0;
    MEM_WB_rd <= 0;
    MEM_WB_we <= 0;

    cycle_count <= 0;
    instruction_count <= 0;
    stall_count <= 0;
    branch_count <= 0;
    flush_count <= 0;
end
else
begin

    cycle_count <= cycle_count + 1;

    if(branch_taken)
    begin
        
        branch_count <= branch_count + 1;
        flush_count <= flush_count + 1;

        IF_ID_instr <= 16'd0;
        
        ID_EX_rd1 <= 0;
        ID_EX_rd2 <= 0;
        ID_EX_imm <= 0;

        ID_EX_rs1 <= 0;
        ID_EX_rs2 <= 0;
        ID_EX_rd <= 0;

        ID_EX_alu_ctrl <= 0;

        ID_EX_we <= 0;
        ID_EX_use_imm <= 0;
        ID_EX_mem_read <= 0;
        ID_EX_mem_write <= 0;
    end
    else if(stall)
    begin
        
        stall_count <= stall_count + 1;
        
        IF_ID_instr <= IF_ID_instr;

        ID_EX_rd1 <= 0;
        ID_EX_rd2 <= 0;
        ID_EX_imm <= 0;

        ID_EX_rs1 <= 0;
        ID_EX_rs2 <= 0;
        ID_EX_rd <= 0;

        ID_EX_alu_ctrl <= 0;

        ID_EX_we <= 0;
        ID_EX_use_imm <= 0;
        ID_EX_mem_read <= 0;
        ID_EX_mem_write <= 0;
    end
    else
    begin
        IF_ID_instr <= instruction;

        ID_EX_rd1 <= rd1;
        ID_EX_rd2 <= rd2;
        ID_EX_imm <= imm;

        ID_EX_rs1 <= rs1;
        ID_EX_rs2 <= rs2;
        ID_EX_rd <= rd;

        ID_EX_alu_ctrl <= alu_ctrl;

        ID_EX_we <= we;
        ID_EX_use_imm <= use_imm;
        ID_EX_mem_read <= mem_read;
        ID_EX_mem_write <= mem_write;
    end

    EX_MEM_result <= alu_result;
    EX_MEM_rd2 <= ID_EX_rd2;
    EX_MEM_rd <= ID_EX_rd;

    EX_MEM_we <= ID_EX_we;
    EX_MEM_mem_read <= ID_EX_mem_read;
    EX_MEM_mem_write <= ID_EX_mem_write;

    MEM_WB_data <= EX_MEM_mem_read ? mem_out : EX_MEM_result;
    MEM_WB_rd <= EX_MEM_rd;
    MEM_WB_we <= EX_MEM_we;
    
    if(EX_MEM_we)
    instruction_count <= instruction_count + 1;

end

end

assign debug_pc     = pc_out;
assign debug_instr  = instruction;

assign debug_cycles = cycle_count;
assign debug_instrs = instruction_count;
assign debug_cpi    = cpi_x100;

assign debug_stalls   = stall_count;
assign debug_branches = branch_count;
assign debug_flushes  = flush_count;

endmodule