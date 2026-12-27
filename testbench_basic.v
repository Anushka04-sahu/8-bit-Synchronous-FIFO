module tb_synchronous_fifo;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    // Instantiate FIFO
    synchronous_fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        $dumpfile("fifo.vcd");
        $dumpvars(0, tb_synchronous_fifo);

        // Initial values
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #10;
        rst = 0;

        // Write data into FIFO
        repeat (5) begin
            @(negedge clk);
            wr_en = 1;
            data_in = data_in + 8'd10;
        end

        @(negedge clk);
        wr_en = 0;

        // Read data from FIFO
        repeat (5) begin
            @(negedge clk);
            rd_en = 1;
        end

        @(negedge clk);
        rd_en = 0;

        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t | Input=%d | Output=%d | Write=%b | Read=%b | Full=%b | Empty=%b",
                 $time, data_in, data_out, wr_en, rd_en, full, empty);
    end

endmodule