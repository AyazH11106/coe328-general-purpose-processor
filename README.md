# Simple General-Purpose Processor (VHDL, Quartus)

An 8-bit processor datapath with a microcoded control unit, written in VHDL and wired together as Quartus schematics for the Altera DE2 board. Built for Lab 6 of COE 328 (Digital Systems) at Toronto Metropolitan University.

**Authors:** Ayaz Hasan and Suhail Abdelmola

## How it works

```
A[7..0] --> reg8 --\
                    ALU --> two hex digits + minus sign
B[7..0] --> reg8 --/ ^
                     | OP[15..0], one-hot
        fsm9 --> dec4x16
         |
         +--> state digit, student ID digit
```

| Block | File | Role |
| --- | --- | --- |
| Input storage | `reg8.vhd` | Two 8-bit latches with active-low reset. Transparent while the clock is high; hold while it is low. |
| Control FSM | `fsm9.vhd` | Nine-state Moore machine. Advances on each rising clock edge while `data_in` is 1, then wraps from state 8 to 0. Also outputs one student ID digit per state. |
| Decoder | `dec4x16.vhd` | Turns the state into a one-hot 16-bit opcode. Outputs all zeros when disabled. |
| ALU | `alu_core1.vhd`, `alu_core2.vhd` | Combinational. Selects one of nine operations from the opcode. |
| Display | `sseghex.vhd` | Hex to seven-segment decoder (active low) with a minus sign output. |

## The three parts

Each folder is a separate Quartus project.

| Folder | Top level | What changes |
| --- | --- | --- |
| `part1` | `Lab6_problem1.bdf` | Base design with the standard ALU |
| `part2` | `Lab6_problem2.bdf` | ALU replaced by `alu_core2`, with nine custom operations |
| `part3` | `Lab6_problem3.bdf` | Part 1 ALU, plus an extra display showing `y` if the current student ID digit has odd parity (an odd number of 1 bits) and `n` if even |

### ALU operations

Example results are in hex, for A = `2C` and B = `15`.

| State | Parts 1 and 3 | Example | Part 2 | Example |
| --- | --- | --- | --- | --- |
| 0 | A + B | `41` | A - B | `17` |
| 1 | A - B | `17` | Two's complement of B | `EB` |
| 2 | NOT A | `D3` | Upper nibble of A, lower nibble of B | `25` |
| 3 | A NAND B | `FB` | Zero | `00` |
| 4 | A NOR B | `C2` | B - 5 | `10` |
| 5 | A AND B | `04` | A with its bits reversed | `34` |
| 6 | A XOR B | `39` | B shifted left 3, filled with 1s | `AF` |
| 7 | A OR B | `3D` | A + 3 | `2F` |
| 8 | A XNOR B | `C6` | NOT B | `EA` |

Results are 8 bits, so the carry out of an addition is dropped. When A < B, A - B is shown in two's complement with the minus sign lit.

## Board and tools

- Altera DE2 board, Cyclone II `EP2C35F672C6`
- Quartus II 13.0 SP1. This is the last Quartus version that supports Cyclone II.

### Controls and displays

| DE2 | Signal | Function |
| --- | --- | --- |
| SW7-SW0 | `A[7..0]` | Operand A |
| SW15-SW8 | `B[7..0]` | Operand B |
| SW16 | `data_in` | Up: the FSM advances. Down: it holds its state |
| SW17 | `Enable_Decoder` | Up: enables the ALU opcode |
| KEY0 | `clock` | Manual clock |
| KEY1 | `FSM_reset` | Press to return to state 0 |
| KEY2 | `Resetn` | Press to clear the operand latches |
| HEX1, HEX0 | `R_last_four`, `R_first_four` | Result, high and low digits |
| HEX2 | `sign` | Minus sign |
| HEX4 | `state` | Current state |
| HEX5 | `student_id` | Current student ID digit |
| HEX6 | `odd/even` | `y` or `n` (part 3 only) |

The push buttons are active low: releasing KEY0 gives the rising edge that advances the FSM.

## Running it

1. In Quartus II 13.0 SP1, open `Lab6.qpf` in `part1`, `part2` or `part3`.
2. Choose **Processing > Start Compilation**. Pin assignments are already in `Lab6.qsf`.
3. Connect the DE2 over USB-Blaster, open **Tools > Programmer**, and load `output_files/Lab6.sof` in JTAG mode.
4. Set A and B on the switches and turn on SW16 and SW17.
5. Press KEY1 to reset the FSM, then press and release KEY0 to step through the operations.

To simulate, open one of the `.vwf` waveform files in Quartus and run a functional simulation. `Waveform.vwf` is for the full design; the others are for individual blocks and need that block set as the top-level entity.

## Notes

The student ID in `fsm9.vhd` is a placeholder, `123456789`. To use another one, change the nine `student_id` values, and in part 3 the matching `odd_even_display` values.

`latch.vhd`, `sseg.vhd`, `part2/alu_core1.*`, `part2/Lab6_problem1.bdf` and `part3/Lab6_problem1.bdf` are left over from earlier versions and aren't used by the final designs.
