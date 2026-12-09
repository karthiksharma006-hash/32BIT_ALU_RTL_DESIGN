
`timescale 1ns/1ps

module datapath_advanced_tb;

    reg clk, reset, write_enable, writeback_select;
    reg [4:0] read_address_1, read_address_2, write_address;
    reg [31:0] external_write_data;
    reg [3:0] alu_control;

    wire [31:0] alu_result;
    wire zero;

    integer i, passed, failed;

    datapath dut (
        .clk(clk), .reset(reset),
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

    task load_reg;
        input [4:0] addr;
        input [31:0] data;
        begin
            @(negedge clk);
            write_enable = 1;
            writeback_select = 0;
            write_address = addr;
            external_write_data = data;
            @(posedge clk);
            #1 write_enable = 0;
        end
    endtask

    task test_op;
        input [3:0] op;
        input [31:0] expected;
        begin
            alu_control = op;
            #1;
            if (alu_result === expected) begin
                passed = passed + 1;
                $display("PASS OP=%b RESULT=%h", op, alu_result);
            end
            else begin
                failed = failed + 1;
                $display("FAIL OP=%b RESULT=%h EXPECTED=%h",
                         op, alu_result, expected);
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        write_enable = 0;
        writeback_select = 0;
        external_write_data = 0;
        read_address_1 = 0;
        read_address_2 = 0;
        write_address = 0;
        alu_control = 0;
        passed = 0;
        failed = 0;

        #12 reset = 0;

        load_reg(1, 32'd12);
        load_reg(2, 32'd5);

        read_address_1 = 1;
        read_address_2 = 2;
        #1;

        test_op(4'b0000, 32'd17);
        test_op(4'b0001, 32'd7);
        test_op(4'b0010, 32'd4);
        test_op(4'b0011, 32'd13);
        test_op(4'b0100, 32'd9);
        test_op(4'b0101, 32'hFFFFFFF2);
        test_op(4'b0110, 32'd0);
        test_op(4'b0111, 32'd384);
        test_op(4'b1000, 32'd0);
        test_op(4'b1001, 32'd0);

        $display("==============================");
        $display("PASSED = %0d", passed);
        $display("FAILED = %0d", failed);

        if (failed == 0)
            $display("ALL ADVANCED DATAPATH TESTS PASSED!");

        $finish;
    end

endmodule
