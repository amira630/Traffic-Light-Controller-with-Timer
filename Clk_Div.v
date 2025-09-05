module Clk_Div #(parameter [25:0] HALF_INPUT_FREQ = 25_000_000)(
    input wire clk_in,      // Input clock (e.g., 50 MHz)
    input wire rst_n,       // Active low reset
    output reg div_clk      // Output divided clock (1 Hz)
);

    reg [25:0] counter; // 26-bit counter; division ratio is set by HALF_INPUT_FREQ parameter

    always @(posedge clk_in or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 26'b0;
            div_clk <= 1'b0;
        end
        else begin
            if (counter < HALF_INPUT_FREQ) begin // Toggle every HALF_INPUT_FREQ cycles
                counter <= counter + 1;
            end
            else begin
                counter <= 26'b0;
                div_clk <= ~div_clk;
            end
        end
    end

endmodule