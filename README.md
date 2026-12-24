# Verilog
## Latest learning:

Lab 6.0 TCL Scripting — Part 2 (Lists, Arrays, Procedures & File I/O)
---
Intermediate TCL scripting covering list and array manipulation, loops, pass-by-reference procedures, file handling, and regex-based Verilog automation.

- **Labs:** `lab2_0.tcl` (list operations: `list`, `llength`, `lindex`, `lsearch`, `linsert`, `lappend`, `concat`, `lrange`, `join`, `for`/`foreach`), `lab2_1.tcl` (associative arrays and procedures: `array set`/`size`/`names`, `proc`, and `upvar` for GPA averaging), and `lab2_2.tcl` (file I/O and `regsub` converting `interface.txt` module ports into `interface_tb.txt` `reg`/`wire` testbench declarations with `i_`/`o_` prefixes)
- **Assignments:** `Assgn2_0.tcl` (capitalizing a list of city names using `foreach`, `string index`/`toupper`/`range`/`cat`, and `lappend`), `Assgn2_1.tcl` (generating a formatted `Up_Dn_Counter` Verilog module header from parallel port-name and bit-width lists), and `Assgn2_2.tcl` (reading `rtl.txt` and flattening newline-separated RTL filenames into a single space-delimited string with `regsub -all`)
- **Supporting Files:** `interface.txt`, `interface_tb.txt`, and `rtl.txt`
---

## Old

Lab 6.0 TCL Scripting — Part 1 (Basics)
---
Foundational TCL scripting exercises covering variables, command/variable substitution, quoting rules, expression evaluation (`expr`), string manipulation, and basic conditional checks.

- **Labs:** `lab0.tcl` (`puts`, `set`, `expr`, `""` vs. `{}` grouping, and `\$` escaping), `lab1.tcl` (integer and floating-point arithmetic: `+`, `-`, `*`, `/`, `%`), and `lab2.tcl` (email parsing and domain replacement using `string length`, `string range`, `string last`, `string toupper`, `string match`, and `if`/`else`)
- **Assignments:** `Ass0.tcl` (logical `&&`, `||`), `Ass1.tcl` (bitwise `&`, `|`, `^`), and `Ass2.tcl` (math functions `abs()`, `sqrt()`)
---

Lab 5.1 Assignment 5.1 Automatic Garage Door Controller
---
3-state Moore FSM (`IDLE`, `Mv_Dn`, `Mv_Up`) controlling up/down garage door motors (`UP_M`, `DN_M`) based on push-button activation (`Activate`) and limit sensors (`UP_Max`, `DN_Max`), with asynchronous active-low reset (`RST`) and decoupled combinational next-state and output logic.

- **Modules:** `garage_door.v` (`garage_door`) and `garage_door_tb.v` (`garage_door_tb`)
- **Verification:** Self-checking testbench simulated at 50 MHz covering full open/close cycles, mid-travel inputs, invalid sensor states, and asynchronous mid-travel reset (`11/11 PASSED`)

![Lab 5.1 Garage Door Controller Simulation](<./Lab 5.1 Garage Door Controller/simulation.png>)
---

Lab 5.0 Assignment 5.0 Linear Feedback Shift Register (CRC)
---
8-bit right-shifting Galois LFSR for serial CRC generation (`SEED = 8'hD8`, XOR taps feeding `R7`, `R6`, and `R2`), supporting variable-length (1–4 byte) LSB-first serial `DATA` gated by `ACTIVE`, registered serial `CRC`/`Valid` outputs, and asynchronous active-low reset (`RST`).

- **Modules:** `CRC.v` (`CRC`) and `CRC_tb.v` (`CRC_tb`)
- **Verification:** File-driven self-checking testbench (`DATA_h.txt`, `Expec_Out_h.txt`) simulated at 10 MHz (`10/10 PASSED`)

![Lab 5.0 LFSR CRC Simulation](<./Lab 5.0 LFSR/simulation.png>)
---

Lab 4.1 Assignment 4.1 8×16 Register File
---
8×16 register file with a shared 3-bit address bus, 16-bit read/write data buses, mutually exclusive read/write enables on `posedge CLK`, and asynchronous active-low reset (`RST`).

- **Modules:** `register.v` (`Reg_File`) and `register_tb.v` (`register_tb`)
- **Verification:** Self-checking testbench (2 write and 2 read scenarios) simulated at 100 MHz (`Test 1 PASSED`, `Test 2 PASSED`)

![Lab 4.1 8×16 Register File Simulation](<./Lab 4.1 8 x 16 Register File/simulation.png>)
---

Lab 4.0 Assignment 4.0 Modular 16-bit Signed ALU
---
Parameterized, modular 16-bit ALU with registered outputs, asynchronous active-low reset, and a 2×4 block-enable decoder (`ALU_FUNC[3:2]`).

- **Modules:** `ALU_TOP.v`, `Decoder.v`, `Arith_Unit.v` (signed `+`, `-`, `*`, `/`), `Logic_Unit.v` (`AND`, `OR`, `NAND`, `NOR`), `CMP_Unit.v` (`NOP`, `==`, `>`, `<`), and `Shift_Unit.v` (`A >> 1`, `A << 1`, `B >> 1`, `B << 1`)
- **Verification:** 28 test cases simulated at 100 kHz (40% low / 60% high duty cycle)

![Lab 4.0 16-bit Modular ALU Simulation Log](<./Lab 4.0 Assign 16 Bit ALU improved/log.png>)
---

Lab 3.1 Assignment 3.0 16-bit ALU & Testbench
---
▶️ **[Watch 16-Bit ALU ModelSim Verification Demo on YouTube](https://www.youtube.com/watch?v=poTOcCqhMlc)**
![16-bit ALU Synthesis](<./Lab 3.1 Assign 3.0 Design 16-bit ALU/ALU_16B.png>)
![16-bit ALU Simulation](<./Lab 3.1 Assign 3.0 Design 16-bit ALU/Simulation.png>)
---

Lab 3.0.1 Assignment 2.0 Up Dn Counter & Testbench
---
![Lab 3.0.1 Assign 2.0 Up Dn Counter & Testbench](<./Lab 3.0.1 Assign 2.0 Up Dn Counter & Testbench/UpDownCounter.png>)
---

Lab 3.0 simulating with Testbench
---
![Lab 3.0 simulating with Testbench](<./Lab 3.0 simulating with Testbench/simulation_lab_3.png>)
---