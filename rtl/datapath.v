
module datapath (
    input clk,
    input reset,

    // Register File controls
    input write_enable,
    input [4:0] read_address_1,
    input [4:0] read_address_2,
    input [4:0] write_address,

    // External data input
    input [31:0] external_write_data,
    input writeback_select,

    // ALU control
    input [3:0] alu_control,

    // Outputs
    output [31:0] alu_result,
    output zero
);

    wire [31:0] operand_a;
    wire [31:0] operand_b;
    wire [31:0] writeback_data;

    // Write-back MUX
    assign writeback_data =
        (writeback_select) ? alu_result : external_write_data;

    // Register File
    register_file RF (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_data(writeback_data),
        .read_address_1(read_address_1),
        .read_address_2(read_address_2),
        .read_data_1(operand_a),
        .read_data_2(operand_b)
    );

    // ALU
    alu ALU (
        .a(operand_a),
        .b(operand_b),
        .alu_control(alu_control),
        .result(alu_result),
        .zero(zero)
    );

endmodule
