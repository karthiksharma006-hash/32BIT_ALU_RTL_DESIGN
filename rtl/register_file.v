
module register_file (
    input clk,
    input reset,

    // Write port
    input write_enable,
    input [4:0] write_address,
    input [31:0] write_data,

    // Read ports
    input [4:0] read_address_1,
    input [4:0] read_address_2,
    output [31:0] read_data_1,
    output [31:0] read_data_2
);

    // 32 registers, each 32 bits wide
    reg [31:0] registers [0:31];

    integer i;

    // Sequential write and reset logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'b0;
            end
        end
        else if (write_enable && write_address != 5'd0) begin
            registers[write_address] <= write_data;
        end
    end

    // Two asynchronous read ports
    assign read_data_1 =
        (read_address_1 == 5'd0) ? 32'b0 :
        registers[read_address_1];

    assign read_data_2 =
        (read_address_2 == 5'd0) ? 32'b0 :
        registers[read_address_2];

endmodule
