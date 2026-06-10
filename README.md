# Five-Stage Pipelined CPU in Verilog

A custom 16-bit pipelined CPU designed and implemented in Verilog HDL.

This project was built to understand how modern processors improve performance using pipelining, data forwarding, hazard detection, branch handling, and pipeline flushing.

The design was simulated, verified, and synthesized using Intel Quartus Prime for a MAX V FPGA device.

---

## Features

- 5-stage pipeline
  - Instruction Fetch (IF)
  - Instruction Decode (ID)
  - Execute (EX)
  - Memory Access (MEM)
  - Write Back (WB)

- Data forwarding
- Load-use hazard detection
- Pipeline stalls
- Branch handling
- Pipeline flushing
- Performance monitoring counters
- Quartus FPGA synthesis

---

## Architecture

![Architecture](results/architecture.png)

The processor consists of:

- Program Counter
- Instruction Memory
- Register File
- Control Unit
- ALU
- Data Memory
- Pipeline Registers
- Hazard Detection Logic
- Forwarding Logic
- Performance Monitoring Unit

---

## Project Structure

```
CPU_PROJ/
│
├── src/
│   ├── cpu.v
│   ├── alu.v
│   ├── control.v
│   ├── dmem.v
│   ├── pc.v
│   ├── regfile.v
│   ├── if_id.v
│   ├── id_ex.v
│   ├── ex_mem.v
│   ├── mem_wb.v
│   └── instruction memories
│
├── testbench/
│   └── cpu_tb.v
│
├── results/
│   ├── architecture.png
│   ├── rtl_hierarchy.png
│   ├── technology_map.png
│   ├── resource_usage.png
│   ├── branch_waveform.png
│   ├── forwarding_waveform.png
│   ├── hazard_waveform.png
│   ├── performance_waveform.png
│   └── ...
│
└── report/
    └── Report.pdf
```

---

## Pipeline Operation

### Instruction Fetch

The Program Counter generates the instruction address and fetches instructions from instruction memory.

### Instruction Decode

The instruction is decoded and operands are read from the register file.

### Execute

Arithmetic and logical operations are performed by the ALU.

### Memory Access

Load and store instructions access data memory.

### Write Back

Results are written back into the register file.

---

## Hazard Handling

### Data Forwarding

To avoid unnecessary stalls, results are forwarded directly from later stages of the pipeline.

![Forwarding](results/forwarding_waveform.png)

### Load-Use Hazard Detection

If forwarding cannot resolve a dependency, the hazard detection unit inserts a stall.

![Hazard](results/hazard_waveform.png)

---

## Branch Handling

Branches are resolved using comparison logic and target address generation.

When a branch is taken:

1. PC is updated.
2. Incorrect instructions are flushed.
3. Execution continues from the target address.

![Branch](results/branch_waveform.png)

---

## Performance Monitoring

Additional counters were implemented to evaluate pipeline performance.

Implemented counters:

- Cycle Counter
- Instruction Counter
- Stall Counter
- Branch Counter
- Flush Counter
- CPI Calculator

Example simulation output:

![Performance](results/performance_waveform.png)

---

## Quartus Synthesis Results

### RTL View

![RTL](results/rtl_hierarchy.png)

### Technology Map

![Technology Map](results/technology_map.png)

### Resource Utilization

![Resource Usage](results/resource_usage.png)

Target FPGA:

- Intel MAX V
- Device: 5M2210ZF324C4

Resource utilization after synthesis:

| Resource | Usage |
|-----------|-----------|
| Logic Elements | 1628 / 2210 |
| Registers | 249 |
| LABs | 181 / 221 |
| I/O Pins | 218 / 271 |

---

## Interesting Things Learned

While building this project I spent most of the time debugging:

- forwarding paths
- pipeline register timing
- branch flushing
- load-use hazards
- instruction dependencies

The actual ALU was much easier than getting all pipeline stages to work together correctly.

Understanding these interactions gave me a much better appreciation for how real processors achieve high performance.

---

## Future Improvements

Possible extensions:

- Branch prediction
- Instruction cache
- Data cache
- Larger instruction set
- Multiply/Divide unit
- FPGA board implementation

---

## Tools Used

- Verilog HDL
- Intel Quartus Prime Lite
- ModelSim / Quartus Simulation
- Git
- GitHub

---

## Author

Soumyadeep Dutta

B.Tech VLSI Design and Technology  
Vellore Institute of Technology, Chennai

GitHub: https://github.com/soumyadeepdutta0205-sudo
