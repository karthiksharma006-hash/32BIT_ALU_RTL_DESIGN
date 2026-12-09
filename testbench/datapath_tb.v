
`timescale 1ns/1ps

module datapath_tb;

    reg clk, reset;
    reg write_enable;
    reg [4:0] read_address_1, read_address_2, write_address;
    reg [31:0] external_write_data;
    reg writeback_select;
    reg [3:0] alu_control;

    wire [31:0] alu_result;
    wire zero;

    integer pass_count, fail_count;

    datapath dut (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .read_address_1(read_address_1),
        .read_address_2(read_address_2),
        .write_address(write_address),
        .external_write_data(external_write_data),
        .writeback_select(writeback_select),
        .alu_control(alu_control),
        .alu_result(alu_result),
        .zero(zero)
    );

    always #5 clk = ~clk;

    task load_register;
        input [4:0] address;
        input [31:0] data;
        begin
            @(negedge clk);
            write_enable = 1;
            writeback_select = 0;
            write_address = address;
            external_write_data = data;

            @(posedge clk);
            #1;
            write_enable = 0;
        end
    endtask

    task store_alu_result;
        input [4:0] address;
        begin
            @(negedge clk);
            write_enable = 1;
            writeback_select = 1;
            write_address = address;

            @(posedge clk);
            #1;
            write_enable = 0;
        end
    endtask

    task check_result;
        input [31:0] expected;
        begin
            #1;
            if (alu_result !== expected) begin
                $display("FAIL: RESULT=%h EXPECTED=%h",
                         alu_result, expected);
                fail_count = fail_count + 1;
            end
            else begin
                $display("PASS: ALU RESULT=%h", alu_result);
                pass_count = pass_count + 1;
            end
        end
    endtask

    task check_register;
        input [4:0] address;
        input [31:0] expected;
        begin
            read_address_1 = address;
            #1;

            if (dut.operand_a !== expected) begin
                $display("FAIL: REG[%0d]=%h EXPECTED=%h",
                         address, dut.operand_a, expected);
                fail_count = fail_count + 1;
            end
            else begin
                $display("PASS: REG[%0d]=%h",
                         address, dut.operand_a);
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("simulation/datapath_wave.vcd");
        $dumpvars(0, datapath_tb);

        clk = 0;
        reset = 1;
        write_enable = 0;
        write_address = 0;
        external_write_data = 0;
        writeback_select = 0;
        read_address_1 = 0;
        read_address_2 = 0;
        alu_control = 0;

        pass_count = 0;
        fail_count = 0;

        #12;
        reset = 0;

        // Load operands
        load_register(5, 32'd20);
        load_register(10, 32'd30);

        // Addition
        read_address_1 = 5;
        read_address_2 = 10;
        alu_control = 4'b0000;
        #1;
        check_result(32'd50);

        // Store addition result
        store_alu_result(15);
        check_register(15, 32'd50);

        // Subtraction
        read_address_1 = 10;
        read_address_2 = 5;
        alu_control = 4'b0001;
        #1;
        check_result(32'd10);

        // Store subtraction result
        store_alu_result(16);
        check_register(16, 32'd10);

        $display("==============================");
        $display("PASSED = %0d", pass_count);
        $display("FAILED = %0d", fail_count);

        if (fail_count == 0)
            $display("ALL DATAPATH TESTS PASSED!");
        else
            $display("DATAPATH VERIFICATION FAILED!");

        $finish;
    end

endmodule
