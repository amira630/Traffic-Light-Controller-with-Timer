`timescale 1ns/1ps
module Traffic_Light_Controller_tb();

    /////////////////////////////////////////////////////////
    ///////////////////// Parameters ////////////////////////
    /////////////////////////////////////////////////////////

    parameter CLOCK_PERIOD = 1_000_000_000;

    /////////////////////////////////////////////////////////
    /////////// Testbench Signal Declaration ////////////////
    /////////////////////////////////////////////////////////

    reg clk_tb, rst_n_tb;
    wire [2:0] North_tb, South_tb, East_tb, West_tb;

    ////////////////////////////////////////////////////////
    /////////////////// DUT Instantation ///////////////////
    ////////////////////////////////////////////////////////

    Traffic_Light_Controller DUT(.clk(clk_tb), .rst_n(rst_n_tb), .North(North_tb), .South(South_tb), .East(East_tb), .West(West_tb));

    ////////////////////////////////////////////////////////
    ////////////////// Clock Generator  ////////////////////
    ////////////////////////////////////////////////////////

    always #(CLOCK_PERIOD/2) clk_tb = ~clk_tb;

    ////////////////////////////////////////////////////////
    /////////// Applying Stimulus on Inputs //////////////// 
    ////////////////////////////////////////////////////////

    initial begin
        // System Functions
        $dumpfile("Traffic_Light_Controller.vcd");
        $dumpvars;

        // initialization
        initialize();
        check_out(3'b100, 3'b100, 3'b001, 3'b001); // Initial state after reset: NS Green, EW Red
        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b100, 3'b100, 3'b001, 3'b001); // For 10 clk cycles: NS Green, EW Red
        end
        
        repeat(3) begin
             @(negedge clk_tb);
            check_out(3'b010, 3'b010, 3'b001, 3'b001); // For 3 clock cycle: NS Yellow, EW Red
        end

        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b100, 3'b100); // For 10 clock cycles: NS Red, EW Green
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b010, 3'b010); // For 3 clock cycles: NS Red, EW Yellow
        end

        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b100, 3'b100, 3'b001, 3'b001); // For 10 clock cycles: NS Green, EW Red
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b010, 3'b010, 3'b001, 3'b001); // For 3 clock cycles: NS Yellow, EW Red
        end

        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b100, 3'b100); // For 10 clock cycles: NS Red, EW Green
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b010, 3'b010); // For 3 clock cycles: NS Red, EW Yellow
        end

        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b100, 3'b100, 3'b001, 3'b001); // For 10 clock cycles: NS Green, EW Red
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b010, 3'b010, 3'b001, 3'b001); // For 3 clock cycles: NS Yellow, EW Red
        end

        reset();

        check_out(3'b100, 3'b100, 3'b001, 3'b001); // Initial state after reset: NS Green, EW Red
        
        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b100, 3'b100, 3'b001, 3'b001); // For 10 clock cycles: NS Green, EW Red
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b010, 3'b010, 3'b001, 3'b001); // For 3 clock cycles: NS Yellow, EW Red
        end

        repeat(10) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b100, 3'b100); // For 10 clock cycles: NS Red, EW Green
        end

        repeat(3) begin
            @(negedge clk_tb);
            check_out(3'b001, 3'b001, 3'b010, 3'b010); // For 3 clock cycles: NS Red, EW Yellow
        end

        #(100*CLOCK_PERIOD)
        $stop;
    end

    ////////////////////////////////////////////////////////
    /////////////////////// TASKS //////////////////////////
    ////////////////////////////////////////////////////////

    /////////////// Signals Initialization //////////////////

    task initialize;
        begin
            clk_tb  	  = 1'b0;
            rst_n_tb  	  = 1'b0;
            #(CLOCK_PERIOD)
            reset();
        end	
    endtask

    ///////////////////////// RESET /////////////////////////

    task reset;
        begin
            rst_n_tb = 1'b1;
            #(CLOCK_PERIOD)
            rst_n_tb = 1'b0;
            #(CLOCK_PERIOD)
            rst_n_tb = 1'b1;
        end
    endtask

    ////////////////// Check Out Response  ////////////////////

    task check_out;
        input reg [2:0] North_expec,
                        South_expec,
                        East_expec,
                        West_expec;
        begin
            // Check if the outputs match the expected values
            if(North_tb === North_expec && South_tb === South_expec &&
               East_tb === East_expec && West_tb === West_expec) 
                $display("Test Case has succeeded");
            else
                $display("Test Case has failed at %0t", $time);
        end
    endtask
endmodule