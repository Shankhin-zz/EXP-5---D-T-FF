# EXP-5-DFF-TFF
## Design and Verification of D Flip-Flop and T Flip-Flop

### Aim
To design and verify a D Flip-Flop and a T Flip-Flop using Verilog HDL, and to observe their behaviour using a testbench and VCD waveform.

### Software Required
- Synopsys VCS
- Synopsys DVE
- Linux Terminal
- Verilog HDL

### Theory / Synopsis
A **D Flip-Flop** (Data / Delay Flip-Flop) is an edge-triggered sequential element that transfers the value present at its input `D` to the output `Q` on the active (rising) edge of the clock. It is commonly used to store one bit of data and eliminates the race-around problem seen in level-triggered latches.

A **T Flip-Flop** (Toggle Flip-Flop) is an edge-triggered sequential element whose output toggles (complements) on every active clock edge when the toggle input `T` is high, and holds its previous state when `T` is low. It is widely used in counter and frequency-divider circuits.

### Boolean / Characteristic Equations
- **D Flip-Flop:** `Q(next) = D`
- **T Flip-Flop:** `Q(next) = T ⊕ Q` (`Q(next) = Q` if `T = 0`, `Q(next) = Q'` if `T = 1`)

### Files Used
| File | Description |
| :--- | :--- |
| `d_flipflop.v` | D Flip-Flop Verilog design file |
| `tb_d_flipflop.v` | D Flip-Flop Verilog testbench |
| `t_flipflop.v` | T Flip-Flop Verilog design file |
| `tb_t_flipflop.v` | T Flip-Flop Verilog testbench |

<img width="625" height="50" alt="Files" src="https://github.com/user-attachments/assets/65034a51-5642-46ac-940a-f7ee975cea9c" />

---

### 1. D Flip-Flop

#### Verilog Design File (`d_flipflop.v`)
```verilog
module d_flipflop (
    input D,
    input clk,
    output reg Q
);
    always @(posedge clk)
    begin
        Q <= D;
    end
endmodule
```

#### Testbench (`tb_d_flipflop.v`)
```verilog
module tb_d_flipflop;
    reg D, clk;
    wire Q;

    d_flipflop uut (
        .D(D),
        .clk(clk),
        .Q(Q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("d_flipflop.vcd");
        $dumpvars(0, tb_d_flipflop);
        D = 0;
        #10 D = 1;
        #10 D = 0;
        #10 D = 1;
        #20 $finish;
    end
endmodule
```

#### D Flip-Flop Truth Table
| Clock | D | Q (Next State) |
| :---: | :---: | :---: |
| ↑ (Rising Edge) | 0 | 0 |
| ↑ (Rising Edge) | 1 | 1 |
| No Rising Edge | X | Previous Q |

---

### 2. T Flip-Flop

#### Verilog Design File (`t_flipflop.v`)
```verilog
module t_flipflop (
    input T,
    input clk,
    input reset,
    output reg Q
);
    always @(posedge clk or posedge reset)
    begin
        if (reset)
            Q <= 1'b0;
        else if (T == 1'b1)
            Q <= ~Q;
        else
            Q <= Q;
    end
endmodule
```

#### Testbench (`tb_t_flipflop.v`)
```verilog
module tb_t_flipflop;
    reg T;
    reg clk;
    reg reset;
    wire Q;

    t_flipflop uut (
        .T(T),
        .clk(clk),
        .reset(reset),
        .Q(Q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("t_flipflop.vcd");
        $dumpvars(0, tb_t_flipflop);
        reset = 1;
        T = 0;
        #10 reset = 0;
        #10 T = 1;
        #20 T = 0;
        #10 T = 1;
        #20 T = 0;
        #10 T = 1;
        #20 $finish;
    end
endmodule
```

#### T Flip-Flop Truth Table
| Clock | T | Present Q | Next Q |
| :---: | :---: | :---: | :---: |
| ↑ (Rising Edge) | 0 | 0 | 0 |
| ↑ (Rising Edge) | 0 | 1 | 1 |
| ↑ (Rising Edge) | 1 | 0 | 1 |
| ↑ (Rising Edge) | 1 | 1 | 0 |

<img width="349" height="264" alt="Truth Table" src="https://github.com/user-attachments/assets/d05e6f9d-ff68-466e-9eb8-52e22fa1b961" />

---

### Simulation Procedure

**STEP 1 – Open Terminal**
Open a terminal in the experiment folder.

**STEP 2 – Load Synopsys Environment**
```bash
source /synopsys/start.sh
```

**STEP 3 – Compile Using VCS**
```bash
vcs d_flipflop.v tb_d_flipflop.v -full64
# and for T Flip-Flop:
vcs t_flipflop.v tb_t_flipflop.v -full64
```
If compilation is successful, VCS generates the simulation executable:
`simv`

**STEP 4 – Run Simulation**
```bash
./simv
```
A VCD waveform file is generated (`d_flipflop.vcd` / `t_flipflop.vcd`).

**STEP 5 – Open DVE**
```bash
dve -full64
```
Other option:
```bash
dve -full64 &
```
A DVE environment will open.

### DVE Waveform Verification
In DVE:
1. Open the testbench hierarchy.
2. Locate the signals (`clk`, `rst`/`reset`, `D`, `T`, `Q`).
3. Add the signals to the waveform window.
4. Run / inspect the waveform.
5. Verify that for D Flip-Flop, `Q` follows `D` on every rising edge of `clk` when `rst = 0`.
6. Verify that for T Flip-Flop, `Q` toggles on every rising edge of `clk` when `T = 1` and `rst = 0`, and holds its value when `T = 0`.
7. Confirm that `Q` goes to `0` immediately whenever `rst = 1`, independent of `clk`.

The waveform should agree with the truth table.

### Expected Result
The D Flip-Flop and T Flip-Flop were realized using Verilog HDL:
- `Q(next) = D` (D Flip-Flop)
- `Q(next) = T ⊕ Q` (T Flip-Flop)

The design was compiled and simulated using Synopsys VCS, and the functionality was verified using DVE waveform analysis, matching the expected truth table.

### Output (DVE Waveforms)
**D Flip-Flop (`clk`, `rst`, `D`, `Q`):**

![D Flip-Flop DVE Waveform](dve_d_flipflop.png)

**T Flip-Flop (`clk`, `rst`, `T`, `Q`):**

![T Flip-Flop DVE Waveform](dve_t_flipflop.png)

### Viva-Voce Questions
1. What is the difference between a latch and a flip-flop?
2. Why is the D flip-flop also called a 'delay' element?
3. How is a T flip-flop derived from a JK flip-flop?
4. What is the characteristic equation of a T flip-flop, and what does it mean when `T = 1`?
5. What is the difference between synchronous and asynchronous reset? Which one is used here?
6. Why is `posedge` used in the sensitivity list, and what does `posedge clk or posedge reset` achieve?
7. What is the purpose of a Verilog testbench?
8. Why is a VCD file generated, and what does `$dumpvars(0, tb)` do?
9. How would you construct a T flip-flop using a D flip-flop and an XOR gate?
10. How can a chain of T flip-flops be used to build an asynchronous binary counter?

### Result
Thus, the D Flip-Flop and T Flip-Flop were designed, implemented using Verilog HDL, successfully simulated using Synopsys VCS, and verified using Synopsys DVE.
