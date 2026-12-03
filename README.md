# Automated RTL Synthesis Using Yosys and Tcl

## Day 2 – VLSI Bootcamp Project

## 1. Project Overview

This project demonstrates the automation of RTL synthesis using **Yosys** and **Tcl (Tool Command Language)**.

A Verilog-based Arithmetic Logic Unit (ALU) is used as the input design. The RTL design is processed using Yosys to generate a synthesized Verilog netlist and synthesis statistics.

Tcl scripting is used to automate the complete synthesis workflow, including directory creation, Yosys script generation, tool execution, error handling, and report generation.

The main objective is to understand how Tcl can be used to automate EDA tools and make the RTL synthesis process repeatable and efficient.

## 2. Project Objectives

- Understand the RTL synthesis process.
- Learn basic Yosys commands.
- Synthesize a Verilog-based ALU design.
- Understand the difference between RTL and a synthesized netlist.
- Learn basic Tcl scripting concepts.
- Automate Yosys execution using Tcl.
- Generate synthesis statistics and execution logs.
- Understand error handling and debugging in automation scripts.

## 3. Tools and Technologies Used

| Tool / Technology | Purpose |
|---|---|
| Linux | Command-line environment |
| Verilog HDL | RTL design description |
| Yosys | RTL synthesis |
| Tcl | Synthesis automation |
| Nano | Text editor |
| GitHub | Project documentation and version control |

## 4. Project Directory Structure

```text
Automated-RTL-Synthesis-Yosys-Tcl/
│
├── README.md
│
├── rtl/
│   └── alu.v
│
├── scripts/
│   └── alu_synth.ys
│
├── tcl/
│   └── run_alu_synth.tcl
│
├── netlist/
│   └── alu_synth.v
│
├── reports/
│   ├── alu_statistics.txt
│   └── alu_status.txt
│
├── logs/
│   └── alu_synthesis.log
│
└── screenshots/
    ├── yosys_execution.png
    ├── tcl_execution.png
    └── synthesis_report.png
```

**Note:** The directory structure above represents the recommended GitHub organization. The original RTL was maintained in the Day 1 Verilog project and can be copied into the `rtl/` folder for a self-contained repository. Include the actual generated files and screenshots when uploading.

## 5. Understanding the Input Design – ALU

An Arithmetic Logic Unit (ALU) is a digital circuit that performs arithmetic and logical operations.

The ALU used in this project contains the following signals:

| Signal | Description |
|---|---|
| A | First input operand |
| B | Second input operand |
| sel | Operation selection signal |
| Y | ALU result |
| carry | Carry output |

The operations supported depend on the original Verilog RTL and include operations such as:

- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR

The selection signal determines which operation is performed.

## 6. Understanding Yosys

Yosys is an open-source RTL synthesis tool.

It converts a Verilog RTL description into a lower-level hardware representation through processing, optimization, and synthesis.

### Important Yosys Commands

| Command | Description |
|---|---|
| `read_verilog` | Reads the Verilog RTL file |
| `hierarchy` | Processes the module hierarchy |
| `proc` | Converts procedural blocks into logic |
| `opt` | Performs logic optimization |
| `check` | Checks the design for structural problems |
| `synth` | Performs RTL synthesis |
| `stat` | Displays synthesis statistics |
| `write_verilog` | Generates the synthesized Verilog netlist |

## 7. Yosys Synthesis Script

The Yosys script is stored in:

`scripts/alu_synth.ys`

The script contains the commands required to synthesize the ALU design.

### Example Script

```text
read_verilog rtl/alu.v

hierarchy -top alu

proc

opt

check

synth -top alu

stat

write_verilog netlist/alu_synth.v
```

### Execution Command

```bash
yosys -s scripts/alu_synth.ys
```

This command launches Yosys and executes all the commands present in the synthesis script.

## 8. Understanding Tcl Automation

Tcl stands for Tool Command Language.

It is a scripting language used to automate repetitive tasks and control engineering tools.

In this project, Tcl is responsible for controlling the Yosys synthesis workflow.

### Important Tcl Commands

| Tcl Command | Purpose |
|---|---|
| `puts` | Displays messages |
| `set` | Creates variables |
| `$variable` | Accesses variable values |
| `if` | Performs conditional execution |
| `file` | Handles files and directories |
| `exec` | Executes external programs |
| `catch` | Handles execution errors |
| `open` | Opens files |
| `close` | Closes files |

## 9. Tcl Automation Workflow

The main automation script is:

`tcl/run_alu_synth.tcl`

The Tcl script performs the following tasks:

1. Defines the project and RTL file paths.
2. Creates the required output directories.
3. Generates a Yosys command script.
4. Executes Yosys using Tcl's `exec` command.
5. Handles execution errors using `catch`.
6. Generates the synthesized Verilog netlist.
7. Saves synthesis statistics.
8. Generates a synthesis status report.
9. Stores the execution log.

### Execute the Tcl Script

```bash
tclsh tcl/run_alu_synth.tcl
```

## 10. How Tcl and Yosys Work Together

Tcl and Yosys have different responsibilities.

**Tcl – Automation Controller**

- Defines input and output paths.
- Creates directories.
- Generates Yosys scripts.
- Executes Yosys.
- Handles errors.
- Organizes reports and logs.

**Yosys – Synthesis Engine**

- Reads Verilog RTL.
- Processes the design.
- Converts procedural blocks into logic.
- Optimizes the design.
- Performs synthesis.
- Generates the netlist.
- Produces synthesis statistics.

### Overall Workflow

```text
             Verilog RTL
                alu.v
                  |
                  v
          Tcl Automation Script
          run_alu_synth.tcl
                  |
                  v
        Generates Yosys Script
             alu_auto.ys
                  |
                  v
           Executes Yosys
                  |
                  v
          RTL Synthesis Flow
                  |
                  v
          Optimized Logic
                  |
                  v
         Synthesized Netlist
             alu_synth.v
                  |
          -----------------
          |       |       |
          v       v       v
       Netlist  Reports  Logs
```

**Important:** Tcl does not perform the actual hardware synthesis. It controls and automates Yosys, which performs the synthesis operations.

## 11. Project Execution

Navigate to the project directory:

```bash
cd ~/VLSI_Bootcamp/Day2_Yosys_TCL
```

Check the current working directory:

```bash
pwd
```

List the project files:

```bash
ls
```

Run the Yosys synthesis script:

```bash
yosys -s scripts/alu_synth.ys
```

Run the Tcl automation script:

```bash
tclsh tcl/run_alu_synth.tcl
```

Check the synthesized netlist:

```bash
ls -lh netlist/alu_synth.v
```

View the synthesis statistics:

```bash
cat reports/alu_statistics.txt
```

View the synthesis status:

```bash
cat reports/alu_status.txt
```

View the execution log:

```bash
tail -20 logs/alu_synthesis.log
```

## 12. Debugging and Issues Faced

During the project, two issues were encountered and resolved.

### Issue 1: Incorrect RTL File Path

Yosys received an incorrectly formatted file path containing braces.

**Correction:**

The Tcl statement was modified to generate a properly quoted Yosys command:

```tcl
puts $fp "read_verilog \"$rtl_file\""
```

This ensured that the generated Yosys script contained the correct file path syntax.

### Issue 2: Statistics Report File Creation

An absolute report path caused an error in the original setup.

**Correction:**

The Yosys command was modified to use a relative path:

```tcl
puts $fp "tee -o reports/alu_statistics.txt stat"
```

This allowed Yosys to generate the statistics report in the reports directory.

### Key Learning from Debugging

- Correct file path handling is important.
- Tcl and Yosys use different command syntaxes.
- Relative paths depend on the current working directory.
- Error messages help identify problems.
- Generated files should always be verified.

## 13. Final Synthesis Results

The final ALU synthesis report contained the following statistics:

### Overall Statistics

| Parameter | Result |
|---|---:|
| Total Generic Cells | 116 |
| Wire Bits | 127 |
| Wires | 116 |
| Structural Check Problems | 0 |

### Generic Logic Cell Distribution

| Logic Cell | Count |
|---|---:|
| ANDNOT | 37 |
| AND | 7 |
| MUX | 5 |
| NAND | 3 |
| NOR | 8 |
| NOT | 2 |
| ORNOT | 5 |
| OR | 38 |
| XNOR | 3 |
| XOR | 8 |
| **Total** | **116** |

**Note:** These are generic technology-independent logic cell statistics reported by Yosys. They do not represent physical standard-cell area or final chip area.

Zero structural check problems indicates that the reported structural checks found no problems. It does not independently establish functional equivalence.

## 14. Final Project Outputs

The automation flow generated the following files:

| File | Description |
|---|---|
| `alu_synth.v` | Synthesized Verilog netlist |
| `alu_statistics.txt` | Synthesis statistics |
| `alu_status.txt` | Synthesis execution status |
| `alu_synthesis.log` | Detailed execution log |

The final Tcl execution displayed:

```text
Starting automated Yosys synthesis...

SYNTHESIS COMPLETED SUCCESSFULLY

Netlist: netlist/alu_synth.v
Statistics: reports/alu_statistics.txt
Log: logs/alu_synthesis.log

Automation successful
```

## 15. Key Learning Outcomes

Through this project, I gained practical knowledge of:

- Verilog RTL and ALU functionality.
- Fundamentals of RTL synthesis.
- Yosys synthesis commands and scripting.
- Tcl programming fundamentals.
- Automating EDA tools using Tcl.
- Generating and executing Yosys scripts.
- Understanding synthesized Verilog netlists.
- Analyzing generic logic cell statistics.
- Debugging file path and script execution errors.
- Generating synthesis reports and execution logs.

## 16. Conclusion

This project successfully demonstrated an automated RTL synthesis workflow using Yosys and Tcl.

Starting from a Verilog-based ALU design, I performed synthesis, generated a synthesized Verilog netlist, analyzed generic logic cell statistics, and automated the entire workflow using Tcl scripting.

The project helped me understand the relationship between RTL design, synthesis tools, scripting, and EDA automation.

It also provided practical experience in writing scripts, debugging errors, managing project files, and generating reports.

## 17. Author

**VLSI Bootcamp – Day 2 Project**

**Project:** Automated RTL Synthesis Using Yosys and Tcl

**Domain:** VLSI Design / Digital Design / RTL Synthesis / EDA Automation

**Tools:** Verilog, Yosys, Tcl, Linux

---

*This project was completed as part of my VLSI Bootcamp learning journey.*
