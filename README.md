# SmartTable for SystemVerilog (SV)

A lightweight, zero-distortion, auto-sizing terminal logging utility for SystemVerilog testbenches. 

<p align="center">
  <img src="assets/smart_table.png" alt="SmartTable Output" width="600">
</p>

When verifying complex IP blocks, traditional `$display` or `$monitor` statements easily break and distort text formatting when signal widths or string sizes change dynamically. `SmartTable` solves this by continuously buffering your simulation data, automatically calculating the maximum width required for every column, and printing a perfectly aligned, pristine table at the end of your simulation run.

---

## Features

* **Zero Distortion:** Automatically calculates and normalizes column widths based on the longest string printed during the entire simulation.
* **Dynamic Column Architecture:** Supports an arbitrary number of columns without breaking layout constraints.
* **Inline Type Formatting:** Explicit helper functions to format signals as Strings, Decimals, Hexadecimals, Binaries (with custom bit widths), and Simulation Time directly inside the argument list.
* **Pure SystemVerilog:** Zero external dependencies, no DPI-C calls, completely synthesizable by standard simulators (Questasim, VCS, Xcelium, Verilator).

---

## API Reference

### Data Formatting Helpers
Wrap your live signals in these functions inside the `add_row` method to control their display format:

| Function               | Input Type      | Description                                     | Example Output      |
| :---                   | :---            | :---                                            |                     |
| `f_time($time)`        | `time`          | Formats current simulation time                 | `120`               |
| `f_str(signal)`        | `string`        | Passes a string or string variable              | `ADD`, `:-D CHERRY` |
| `f_dec(signal)`        | `int` / `logic` | Formats data as a standard decimal              | `101`               |
| `f_hex(signal)`        | `int` / `logic` | Formats data as a hex value with prefix         | `0x30`              |
| `f_bin(signal, width)` | `int` / `logic` | Formats data as binary with forced zero padding | `00100101`          |

### Class Methods
* `new(string title)`: Instantiates a new table instance with a centered title header.
* `set_headers(string headers[])`: Sets the column names using a dynamic string array assignment.
* `add_row(string columns[])`: Pushes a new row of formatted data into the printing buffer.
* `print()`: Evaluates the maximum length of all entries, draws borders, and outputs the final table to the console log.

---

## Quick Start Example

### 1. Include the Package
Add the package definition to your codebase (`smart_table_pkg.sv`):

### 2. Integrate with a Testbench Monitor Block (EXAMPLE)
Instantiate the class inside your testbench and call add_row whenever monitored signals change.
```systemverilog

import smart_table_pkg::*;

module tb_top;
    // Testbench tracking signals
    reg [7:0] data_a, data_b;
    reg [8:0] alu_out;
    string    operation;
    string    status_flag;

    SmartTable log_table;

    // Automatic Monitor Loop
    always @(data_a or data_b or alu_out or operation) begin
        #1; // Allow combinational settling time
        log_table.add_row('{ 
            f_time($time), 
            f_str(operation), 
            f_dec(data_a), 
            f_hex(data_b), 
            f_bin(alu_out, 9), 
            f_str(status_flag) 
        });
    end

    initial begin
        log_table = new("ALU VERIFICATION LOG");
        
        // Define Column Headers dynamically
        log_table.set_headers('{ "TIME", "OP", "A (Dec)", "B (Hex)", "OUT (Bin)", "STATUS" });

        // Apply Stimulus
        operation = "ADD"; data_a = 101; data_b = 48;   status_flag = "Normal Execution"; #10;
        operation = "GTE"; data_a = 52;  data_b = 197;  status_flag = ":-D CHERRY";       #10;
        operation = "SUB"; data_a = 255; data_b = 255;  status_flag = "Maximum limits reached on simulation bus architecture"; #10;

        // Print the pristine, automatically adjusted layout at test completion
        log_table.print();
        $finish;
    end
endmodule