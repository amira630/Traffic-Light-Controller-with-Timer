module TOP #(parameter HALF_INPUT_FREQ = 50_000_000,
                       GREEN_TIME = 4'd10,  // Duration for Green light
                       YELLOW_TIME = 4'd3)  // Duration for Yellow light
(
    input wire clk,             // Input clock (e.g., 50 MHz)
    input wire rst_n_div,       // Active low reset
    input wire rst_n,           // Active low reset
    output wire [2:0] North,    // North traffic light (3 bits for Green, Yellow, Red)
    output wire [2:0] South,    // South traffic light (3 bits for Green, Yellow, Red)
    output wire [2:0] East,     // East traffic light (3 bits for Green, Yellow, Red)
    output wire [2:0] West      // West traffic light (3 bits for Green
);

    wire div_clk; // Divided clock signal

    // Instantiate Clock Divider
    Clk_Div #(HALF_INPUT_FREQ) clk_div_inst (
        .clk(clk),
        .rst_n(rst_n_div),
        .div_clk(div_clk)
    );

    // Instantiate Traffic Light Controller
    Traffic_Light_Controller #(GREEN_TIME, YELLOW_TIME) traffic_light_inst (
        .clk(div_clk),
        .rst_n(rst_n),
        .North(North), 
        .South(South),
        .East(East),
        .West(West)
    );
endmodule