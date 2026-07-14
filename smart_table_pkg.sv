/*
 * smart_table_pkg.sv
 * Copyright (C) 2024 Shangkorong Khaling <shangkorongkhaling@gmail.com>
 *
 * Distributed under terms of the MIT license.
 */

package smart_table_pkg;

    // ============================================================================
    // INLINE FORMATTING HELPERS
    // These functions allow you to cast signals directly in the argument list.
    // ============================================================================
    function automatic string f_str (string s); return s; endfunction
    function automatic string f_dec (int v);    return $sformatf("%0d", v); endfunction
    function automatic string f_hex (int v);    return $sformatf("0x%0h", v); endfunction
    function automatic string f_time(time t);   return $sformatf("%0t", t); endfunction
    
    // Binary allows an optional width parameter, e.g., f_bin(val, 8)
    function automatic string f_bin (int v, int width = 8);
        string fmt = $sformatf("%%0%0db", width); 
        return $sformatf(fmt, v);
    endfunction

    // ============================================================================
    // THE SMART TABLE CLASS
    // ============================================================================
    class SmartTable;
        local string title;
        local string headers[];
        local string rows[$][]; // A dynamic queue of dynamic arrays
        local int    col_widths[];

        function new(string t = "SIMULATION LOG");
            title = t;
        endfunction

        // Initializes the table structure and counts columns
        function void set_headers(string h[]);
            headers = h;
            col_widths = new[h.size()];
            foreach (headers[i]) col_widths[i] = headers[i].len();
        endfunction

        // Adds a row to the buffer and dynamically expands column widths if needed
        function void add_row(string r[]);
            if (r.size() != headers.size()) begin
                $display("ERROR: You passed %0d signals, but table has %0d columns.", r.size(), headers.size());
                return;
            end
            
            rows.push_back(r);
            
            // Check if any new data is wider than the current column width
            foreach (r[i]) begin
                if (r[i].len() > col_widths[i]) begin
                    col_widths[i] = r[i].len();
                end
            end
        endfunction

        // Prints the perfectly aligned table
        function void print();
            int total_width = 2; // Account for the left border "||"
            string header_str = "|| ";
            string div = "";

            // Calculate total width of the table
            foreach (col_widths[i]) total_width += col_widths[i] + 3; // +3 for " | "

            // 1. Print Top Border & Title
            $display(get_line("=", total_width));
            $display(center_text(title, total_width));
            $display(get_line("=", total_width));

            // 2. Print Headers
            foreach (headers[i]) begin
                header_str = {header_str, center_text(headers[i], col_widths[i]), " | "};
            end
            $display(header_str);
            $display(get_line("-", total_width));

            // 3. Print All Buffered Rows
            foreach (rows[i]) begin
                string row_str = "|| ";
                foreach (rows[i][j]) begin
                    // Data is typically right-aligned for readability
                    row_str = {row_str, pad_left(rows[i][j], col_widths[j]), " | "};
                end
                $display(row_str);
            end

            // 4. Print Footer
            $display(get_line("=", total_width));
        endfunction

        // --- Internal String Manipulation Logic ---
        local function string get_line(string char, int len);
            string s = "";
            for (int i=0; i<len; i++) s = {s, char};
            return s;
        endfunction

        local function string pad_left(string s, int width);
            int pad = width - s.len();
            string res = "";
            for (int i=0; i<pad; i++) res = {res, " "};
            return {res, s};
        endfunction

        local function string center_text(string s, int width);
            int left_pad = (width - s.len()) / 2;
            int right_pad = width - s.len() - left_pad;
            string res = "";
            for (int i=0; i<left_pad; i++) res = {res, " "};
            res = {res, s};
            for (int i=0; i<right_pad; i++) res = {res, " "};
            return res;
        endfunction

    endclass
endpackage