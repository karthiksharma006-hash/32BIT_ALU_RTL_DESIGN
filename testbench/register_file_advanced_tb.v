
`timescale 1ns/1ps

module register_file_advanced_tb;

    reg clk;
    reg reset;

    reg write_enable;
    reg [4:0] write_address;
    reg [31:0] write_data;

    reg [4:0] read_address_1;
    reg [4:0] read_address_2;

    wire [31:0] read_data_1;
    wire [31:0] read_data_2;

    integer i;
    integer pass_count;
    integer fail_count;

    register_file dut (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_data(write_data),
        .read_address_1(read_address_1),
        .read_address_2(read_address_2),
        .read_data_1(read_data_1),
        .read_data_2(read_data_2)
    );

    always #5 clk = ~clk;

    // Write task
    task write_reg;
        input [4:0] addr;
        input [31:0] data;
        begin
            @(negedge clk);
            write_enable = 1;
            write_address = addr;
            write_data = data;

            @(posedge clk);
            #1;
            write_enable = 0;
        end
    endtask

    // Check both read ports
    task check_reads;
        input [4:0] addr1;
        input [4:0] addr2;
        input [31:0] expected1;
        input [31:0] expected2;

        begin
            read_address_1 = addr1;
            read_address_2 = addr2;

            #1;

            if ((read_data_1 !== expected1) ||
                (read_data_2 !== expected2)) begin

                $display("FAIL: ADDR1=%0d ADDR2=%0d R1=%h R2=%h",
                         addr1, addr2, read_data_1, read_data_2);

                fail_count = fail_count + 1;
            end
            else begin
                $display("PASS: ADDR1=%0d ADDR2=%0d",
                         addr1, addr2);

                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin

        $dumpfile("register_file_advanced_wave.vcd");
        $dumpvars(0, register_file_advanced_tb);

        clk = 0;
        reset = 1;
        write_enable = 0;
        write_address = 0;
        write_data = 0;
        read_address_1 = 0;
        read_address_2 = 0;

        pass_count = 0;
        fail_count = 0;

        // Initial reset
        #12;
        reset = 0;

        // TEST 1: Write data into all 32 registers
        $display("\nTEST 1: Writing all registers");

        for (i = 0; i < 32; i = i + 1) begin
            write_reg(i, 32'hA5000000 | i);
        end

        // TEST 2: Read all registers using both ports
        $display("\nTEST 2: Reading all registers");

        for (i = 0; i < 32; i = i + 1) begin
            if (i == 0)
                check_reads(i, 31-i, 32'd0,
                            32'hA5000000 | (31-i));
            else if (31-i == 0)
                check_reads(i, 31-i, 32'hA5000000 | i,
                            32'd0);
            else
                check_reads(i, 31-i, 32'hA5000000 | i,
                            32'hA5000000 | (31-i));
        end

        // TEST 3: Overwrite register 7
        $display("\nTEST 3: Overwrite register 7");

        write_reg(7, 32'hDEADBEEF);

        check_reads(7, 7, 32'hDEADBEEF, 32'hDEADBEEF);

        // TEST 4: Reset after writing
        $display("\nTEST 4: Reset after writing");

        #2;
        reset = 1;
        #2;

        check_reads(7, 31, 32'd0, 32'd0);

        reset = 0;

        // Final summary
        $display("\n==============================");
        $display("PASSED = %0d", pass_count);
        $display("FAILED = %0d", fail_count);

        if (fail_count == 0)
            $display("ALL ADVANCED TESTS PASSED!");
        else
            $display("ADVANCED VERIFICATION FAILED!");

        $finish;

    end

endmodule
