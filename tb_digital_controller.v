`timescale 1ns/1ps

module tb_digital_controller;

    reg reset, enable, input_a, input_b;
    wire out;

    // Instantiate the Design Under Test (DUT)
    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    integer i;
    reg expected;

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("Case | reset enable a b | expected | observed | status");
        $display("-------------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            expected = (~reset) & enable & input_a & input_b;

            if (out === expected)
                $display("T%02d  |   %b     %b    %b %b |    %b     |    %b     | PASS",
                         i+1, reset, enable, input_a, input_b, expected, out);
            else
                $display("T%02d  |   %b     %b    %b %b |    %b     |    %b     | FAIL",
                         i+1, reset, enable, input_a, input_b, expected, out);
        end

        $finish;
    end

endmodule
