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

<table style="width: 100%; border-collapse: separate; border-spacing: 0; border: 1px solid #e1e4e8; border-radius: 8px; overflow: hidden; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif; box-shadow: 0 4px 6px rgba(0,0,0,0.05);">
  <thead>
    <tr style="background-color: #24292e; color: #ffffff;">
      <th width="25%" style="padding: 12px 16px; text-align: left; font-size: 14px; font-weight: 600; border-bottom: 2px solid #6f42c1;">Function</th>
      <th width="15%" style="padding: 12px 16px; text-align: left; font-size: 14px; font-weight: 600; border-bottom: 2px solid #0052cc;">Input Type</th>
      <th width="40%" style="padding: 12px 16px; text-align: left; font-size: 14px; font-weight: 600; border-bottom: 2px solid #e1e4e8;">Description</th>
      <th width="20%" style="padding: 12px 16px; text-align: left; font-size: 14px; font-weight: 600; border-bottom: 2px solid #22863a;">Example Output</th>
    </tr>
  </thead>
  <tbody>
    <!-- Row 1 -->
    <tr style="background-color: #ffffff; transition: background-color 0.2s;">
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #6f42c1; font-weight: 600; background-color: #f6f8fa; padding: 3px 6px; border-radius: 4px;">f_time($time)</code></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><span style="background-color: #e2f2ff; color: #0052cc; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">time</span></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8; color: #24292e; font-size: 14px;">Formats current simulation time</td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">120</code></td>
    </tr>
    <!-- Row 2 -->
    <tr style="background-color: #f8f9fa; transition: background-color 0.2s;">
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #6f42c1; font-weight: 600; background-color: #f6f8fa; padding: 3px 6px; border-radius: 4px;">f_str(signal)</code></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><span style="background-color: #e2f2ff; color: #0052cc; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">string</span></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8; color: #24292e; font-size: 14px;">Passes a string or string variable</td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">ADD</code>, <code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">:-D CHERRY</code></td>
    </tr>
    <!-- Row 3 -->
    <tr style="background-color: #ffffff; transition: background-color 0.2s;">
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #6f42c1; font-weight: 600; background-color: #f6f8fa; padding: 3px 6px; border-radius: 4px;">f_dec(signal)</code></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><span style="background-color: #e6ffed; color: #22863a; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">int</span> <span style="color: #6a737d; font-size: 12px;">/</span> <span style="background-color: #eff3f6; color: #24292e; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">logic</span></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8; color: #24292e; font-size: 14px;">Formats data as a standard decimal</td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">101</code></td>
    </tr>
    <!-- Row 4 -->
    <tr style="background-color: #f8f9fa; transition: background-color 0.2s;">
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #6f42c1; font-weight: 600; background-color: #f6f8fa; padding: 3px 6px; border-radius: 4px;">f_hex(signal)</code></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><span style="background-color: #e6ffed; color: #22863a; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">int</span> <span style="color: #6a737d; font-size: 12px;">/</span> <span style="background-color: #eff3f6; color: #24292e; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">logic</span></td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8; color: #24292e; font-size: 14px;">Formats data as a hex value with prefix</td>
      <td style="padding: 12px 16px; border-bottom: 1px solid #e1e4e8;"><code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">0x30</code></td>
    </tr>
    <!-- Row 5 -->
    <tr style="background-color: #ffffff; transition: background-color 0.2s;">
      <td style="padding: 12px 16px;"><code style="color: #6f42c1; font-weight: 600; background-color: #f6f8fa; padding: 3px 6px; border-radius: 4px;">f_bin(signal, width)</code></td>
      <td style="padding: 12px 16px;"><span style="background-color: #e6ffed; color: #22863a; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">int</span> <span style="color: #6a737d; font-size: 12px;">/</span> <span style="background-color: #eff3f6; color: #24292e; padding: 4px 8px; border-radius: 20px; font-size: 12px; font-weight: 500;">logic</span></td>
      <td style="padding: 12px 16px; color: #24292e; font-size: 14px;">Formats data as binary with forced zero padding</td>
      <td style="padding: 12px 16px;"><code style="color: #22863a; background-color: #f0fff4; padding: 3px 6px; border-radius: 4px;">00100101</code></td>
    </tr>
  </tbody>
</table>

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