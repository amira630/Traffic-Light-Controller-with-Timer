module Traffic_Light_Controller #(parameter GREEN_TIME = 4'd10,  // Duration for Green light
                                            YELLOW_TIME = 4'd3)  // Duration for Yellow light
(    
    input wire       clk,      // System clock
    input wire       rst_n,    // Active low reset
    output reg [2:0] North,    // North traffic light (3 bits for Green, Yellow, Red)
    output reg [2:0] South,    // South traffic light (3 bits for Green, Yellow, Red)
    output reg [2:0] East,     // East traffic light (3 bits for Green, Yellow, Red)
    output reg [2:0] West      // West traffic light (3 bits for Green, Yellow, Red)
);

    reg [3:0] timer; // 4-bit timer for state duration

    // Moore FSM
    // Gray State encoding
    localparam [1:0] N_S_G = 2'b00, // NS Green, EW Red
                     N_S_Y = 2'b01, // NS Yellow, EW Red
                     E_W_G = 2'b11, // NS Red, EW Green
                     E_W_Y = 2'b10; // NS Red, EW Yellow   

    reg [1:0] current_state, next_state;

    // State transition logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= N_S_G; // Reset to NS Green, EW Red state
            timer <= 4'b0000;
        end
        else begin
            current_state <= next_state;
            if (current_state == next_state)
                timer <= timer + 1;
            else
                timer <= 4'b0000;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            N_S_G: begin
                if (timer < (GREEN_TIME-1))
                    next_state = N_S_G;
                else 
                    next_state = N_S_Y;
            end
            N_S_Y: begin
                if (timer < (YELLOW_TIME-1))
                    next_state = N_S_Y;
                else 
                    next_state = E_W_G;
            end
            E_W_G: begin
                if (timer < (GREEN_TIME-1))
                    next_state = E_W_G;
                else 
                    next_state = E_W_Y;
            end
            E_W_Y: begin
                if (timer < (YELLOW_TIME-1))
                    next_state = E_W_Y;
                else 
                    next_state = N_S_G;
            end
            default: next_state = N_S_G; // Default state
        endcase
    end

    // Output logic 
    always @(*) begin
        case (current_state)
            N_S_G: begin
                North = 3'b100; // Green
                South = 3'b100; // Green
                East  = 3'b001; // Red
                West  = 3'b001; // Red
            end
            N_S_Y: begin
                North = 3'b010; // Yellow
                South = 3'b010; // Yellow
                East  = 3'b001; // Red
                West  = 3'b001; // Red
            end
            E_W_G: begin
                North = 3'b001; // Red
                South = 3'b001; // Red
                East  = 3'b100; // Green
                West  = 3'b100; // Green
            end
            E_W_Y: begin
                North = 3'b001; // Red
                South = 3'b001; // Red
                East  = 3'b010; // Yellow
                West  = 3'b010; // Yellow
            end
            default: begin
                North = 3'b100; // Green
                South = 3'b100; // Green
                East  = 3'b001; // Red
                West  = 3'b001; // Red
            end
        endcase
    end
endmodule