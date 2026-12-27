module tb_synchronous_fifo;

    reg clk, rst, wr_en, rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full, empty;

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

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    integer i;

    initial begin
        $dumpfile("fifo_protection.vcd");
        $dumpvars(0, tb_synchronous_fifo);

        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #12;
        rst = 0;

        // Fill FIFO completely
        for (i = 1; i <= 16; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            data_in = i;
        end

        @(negedge clk);
        wr_en = 0;

        // Attempt extra write when full
        @(negedge clk);
        wr_en = 1;
        data_in = 100;

        @(negedge clk);
        wr_en = 0;

        $display("FULL FLAG AFTER EXTRA WRITE = %b", full);

        // Read all 16 valid entries
        for (i = 1; i <= 16; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;
        end

        @(negedge clk);
        rd_en = 0;

        // Attempt read when empty
        @(negedge clk);
        rd_en = 1;

        @(negedge clk);
        rd_en = 0;

        $display("EMPTY FLAG AFTER EXTRA READ = %b", empty);

        $finish;
    end

endmodule