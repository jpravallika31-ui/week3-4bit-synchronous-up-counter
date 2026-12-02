`timescale 1ns/1ps

module tb_up_counter;

    reg clk;
    reg rst_n;
    wire [3:0] count;

    integer errors;
    integer i;

    up_counter DUT (
        .clk(clk),
        .rst_n(rst_n),
        .count(count)
    );

    // Generate clock with 10 ns period
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 1;
        errors = 0;

        $dumpfile("week3_counter.vcd");
        $dumpvars(0, tb_up_counter);

        // Apply active-low reset
        #2 rst_n = 0;
        #2;

        if (count !== 4'd0) begin
            $display("FAIL: Reset");
            errors = errors + 1;
        end
        else
            $display("PASS: Reset count = 0");

        #2 rst_n = 1;

        // Verify counting from 1 to 15
        for (i = 1; i <= 15; i = i + 1) begin
            @(posedge clk);
            #1;

            if (count !== i) begin
                $display("FAIL: Expected %0d, Got %0d",
                         i, count);
                errors = errors + 1;
            end
            else
                $display("PASS: Count = %0d", count);
        end

        // Verify rollover from 15 to 0
        @(posedge clk);
        #1;

        if (count !== 4'd0) begin
            $display("FAIL: Rollover");
            errors = errors + 1;
        end
        else
            $display("PASS: Rollover 15 -> 0");

        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TOTAL ERRORS = %0d", errors);

        #10;
        $finish;
    end

endmodule
