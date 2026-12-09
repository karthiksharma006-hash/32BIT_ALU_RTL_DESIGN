
`timescale 1ns/1ps

module alu_random_tb;

reg [31:0] a, b;
reg [3:0] alu_control;

wire [31:0] result;
wire zero;

reg [31:0] expected;

integer i;
integer pass_count;
integer fail_count;
integer coverage [0:9];

alu dut (
    .a(a),
    .b(b),
    .alu_control(alu_control),
    .result(result),
    .zero(zero)
);

function [31:0] reference_model;
    input [31:0] x, y;
    input [3:0] op;

    begin
        case (op)
            4'b0000: reference_model = x + y;
            4'b0001: reference_model = x - y;
            4'b0010: reference_model = x & y;
            4'b0011: reference_model = x | y;
            4'b0100: reference_model = x ^ y;
            4'b0101: reference_model = ~(x | y);
            4'b0110: reference_model =
                ($signed(x) < $signed(y)) ? 32'd1 : 32'd0;
            4'b0111: reference_model = x << y[4:0];
            4'b1000: reference_model = x >> y[4:0];
            4'b1001: reference_model = $signed(x) >>> y[4:0];
            default: reference_model = 32'd0;
        endcase
    end
endfunction

task run_test;
    input [31:0] x, y;
    input [3:0] op;

    begin
        a = x;
        b = y;
        alu_control = op;

        expected = reference_model(x, y, op);

        #10;

        coverage[op] = coverage[op] + 1;

        if ((result !== expected) ||
            (zero !== (expected == 32'd0))) begin
            fail_count = fail_count + 1;
            $display("FAIL: OP=%b RESULT=%h EXPECTED=%h",
                     op, result, expected);
        end
        else begin
            pass_count = pass_count + 1;
        end
    end
endtask

initial begin

    pass_count = 0;
    fail_count = 0;

    for (i = 0; i < 10; i = i + 1)
        coverage[i] = 0;

    $display("STARTING ALU COVERAGE VERIFICATION");

    // Guarantee at least one test for every operation
    for (i = 0; i < 10; i = i + 1)
        run_test(32'd25, 32'd5, i);

    // 190 additional randomized tests
    for (i = 0; i < 190; i = i + 1)
        run_test($random, $random, $urandom_range(0, 9));

    $display("--------------------------------");
    $display("TOTAL TESTS = %0d", pass_count + fail_count);
    $display("PASSED      = %0d", pass_count);
    $display("FAILED      = %0d", fail_count);

    $display("--------------------------------");
    $display("FUNCTIONAL COVERAGE REPORT");

    $display("ADD = %0d", coverage[0]);
    $display("SUB = %0d", coverage[1]);
    $display("AND = %0d", coverage[2]);
    $display("OR  = %0d", coverage[3]);
    $display("XOR = %0d", coverage[4]);
    $display("NOR = %0d", coverage[5]);
    $display("SLT = %0d", coverage[6]);
    $display("SLL = %0d", coverage[7]);
    $display("SRL = %0d", coverage[8]);
    $display("SRA = %0d", coverage[9]);

    if (fail_count == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("VERIFICATION FAILED!");

    $finish;
end

endmodule
