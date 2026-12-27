module synchronous_fifo (
    input wire clk,
    input wire rst,
    input wire wr_en,
    input wire rd_en,
    input wire [7:0] data_in,

    output reg [7:0] data_out,
    output wire full,
    output wire empty
);

    // FIFO memory: 16 locations, 8 bits each
    reg [7:0] memory [0:15];

    // Read and write pointers
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;

    // Number of stored elements
    reg [4:0] count;

    // FIFO status flags
    assign full  = (count == 16);
    assign empty = (count == 0);

    // Synchronous FIFO operation
    always @(posedge clk) begin

        if (rst) begin
            wr_ptr   <= 0;
            rd_ptr   <= 0;
            count    <= 0;
            data_out <= 0;
        end

        else begin

            // Write operation
            if (wr_en && !full) begin
                memory[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1;
            end

            // Read operation
            if (rd_en && !empty) begin
                data_out <= memory[rd_ptr];
                rd_ptr <= rd_ptr + 1;
            end

            // Update FIFO count
            case ({wr_en && !full, rd_en && !empty})

                2'b10: count <= count + 1;
                2'b01: count <= count - 1;
                default: count <= count;

            endcase
        end
    end

endmodule