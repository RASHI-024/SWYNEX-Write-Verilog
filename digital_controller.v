module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out
);

    always @(*) begin
        if (reset) begin
            out = 1'b0;          // Reset active unte output 0
        end else if (enable) begin
            out = input_a & input_b; // Enable active unte AND logic
        end else begin
            out = 1'b0;          // Enable off unte output 0
        end
    end

endmodule
