
`timescale 1ns/1ps

module register_file_tb;

    reg clk;
    reg reset;

    reg write_enable;
    reg [4:0] write_address;
    reg [31:0] write_data;

    reg [4:0] read_address_1;
    reg [4:0] read_address_2;

    wire [31:0] read_data_1;
    wire [31:0] read_data_2;

    integer pass_count = 0;
    integer fail_count = 0;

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

    task check;
        input [31:0] expected_1;
        input [31:0] expected_2;
        begin
            #1;
            if ((read_data_1 !== expected_1) ||
                (read_data_2 !== expected_2)) begin
                $display("FAIL: R1=%h R2=%h",
                         read_data_1, read_data_2);
                fail_count = fail_count + 1;
            end
            else begin
                $display("PASS: R1=%h R2=%h",
                         read_data_1, read_data_2);
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("register_file_wave.vcd");
        $dumpvars(0, register_file_tb);

        clk = 0;
        reset = 1;
        write_enable = 0;
        write_address = 0;
        write_data = 0;
        read_address_1 = 0;
        read_address_2 = 0;

        // Test 1: Reset
        #12;
        reset = 0;
        read_address_1 = 0;
        read_address_2 = 1;
        check(32'd0, 32'd0);

        // Test 2: Write 100 into register 5
        @(negedge clk);
        write_enable = 1;
        write_address = 5;
        write_data = 100;

        @(negedge clk);
        write_enable = 0;
        read_address_1 = 5;
        check(32'd100, 32'd0);

        // Test 3: Write 200 into register 10
        @(negedge clk);
        write_enable = 1;
        write_address = 10;
        write_data = 200;

        @(negedge clk);
        write_enable = 0;
        read_address_1 = 5;
        read_address_2 = 10;
        check(32'd100, 32'd200);

        // Test 4: Register zero cannot be overwritten
        @(negedge clk);
        write_enable = 1;
        write_address = 0;
        write_data = 999;

        @(negedge clk);
        write_enable = 0;
        read_address_1 = 0;
        check(32'd0, 32'd200);

        // Test 5: Write disabled
        @(negedge clk);
        write_enable = 0;
        write_address = 5;
        write_data = 999;
        read_address_1 = 5;
        read_address_2 = 10;
        check(32'd100, 32'd200);

        $display("==============================");
        $display("PASSED = %0d", pass_count);
        $display("FAILED = %0d", fail_count);

        if (fail_count == 0)
            $display("ALL REGISTER FILE TESTS PASSED!");
        else
            $display("REGISTER FILE VERIFICATION FAILED!");

        $finish;
    end

endmodule
