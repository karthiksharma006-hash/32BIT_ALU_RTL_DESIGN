
`timescale 1ns/1ps

module alu_tb;

reg [31:0] a, b;
reg [3:0] alu_control;

wire [31:0] result;
wire zero;

integer pass_count;
integer fail_count;

alu dut (
    .a(a),
    .b(b),
    .alu_control(alu_control),
    .result(result),
    .zero(zero)
);

task check;
    input [3:0] op;
    input [31:0] x, y, expected;

    begin
        alu_control = op;
        a = x;
        b = y;

        #10;

        $display("OP=%b A=%h B=%h RESULT=%h EXPECTED=%h ZERO=%b",
                 op, a, b, result, expected, zero);

        if ((result !== expected) ||
            (zero !== (expected == 32'd0))) begin
            $display("TEST FAILED");
            fail_count = fail_count + 1;
        end
        else begin
            $display("TEST PASSED");
            pass_count = pass_count + 1;
        end
    end
endtask

initial begin

    $dumpfile("alu_wave.vcd");
    $dumpvars(0, alu_tb);

    pass_count = 0;
    fail_count = 0;

    check(4'b0000, 32'd20, 32'd10, 32'd30);
    check(4'b0001, 32'd20, 32'd10, 32'd10);
    check(4'b0010, 32'hF0, 32'h0F, 32'h00);
    check(4'b0011, 32'hF0, 32'h0F, 32'hFF);
    check(4'b0100, 32'hAA, 32'h0F, 32'hA5);
    check(4'b0101, 32'hF0, 32'h0F, 32'hFFFFFF00);
    check(4'b0110, 32'd5, 32'd9, 32'd1);
    check(4'b0111, 32'd3, 32'd2, 32'd12);
    check(4'b1000, 32'd16, 32'd2, 32'd4);
    check(4'b1001, 32'hFFFFFFF8, 32'd1, 32'hFFFFFFFC);

    check(4'b0001, 32'd25, 32'd25, 32'd0);
    check(4'b0000, 32'hFFFFFFFF, 32'd1, 32'd0);
    check(4'b0110, 32'hFFFFFFFF, 32'd1, 32'd1);
    check(4'b0010, 32'h00000000, 32'hFFFFFFFF, 32'd0);

    $display("==============================");
    $display("PASSED TESTS = %0d", pass_count);
    $display("FAILED TESTS = %0d", fail_count);

    if (fail_count == 0)
        $display("ALL ALU TESTS PASSED!");
    else
        $display("VERIFICATION FAILED!");

    $finish;

end

endmodule
