`timescale 1ns/1ps
module Clk_Div_tb();

    /////////////////////////////////////////////////////////
    ///////////////////// Parameters ////////////////////////
    /////////////////////////////////////////////////////////

    parameter CLOCK_PERIOD = 20; // 20 ns clock period for 50 MHz clock

    /////////////////////////////////////////////////////////
    /////////// Testbench Signal Declaration ////////////////
    /////////////////////////////////////////////////////////
    reg clk_tb, rst_n_tb, div_clk_expec;
    wire div_clk_tb;

    ////////////////////////////////////////////////////////
    /////////////////// DUT Instantation ///////////////////
    ////////////////////////////////////////////////////////

    Clk_Div #(.HALF_INPUT_FREQ(1/(2*CLOCK_PERIOD*0.000_000_001))) DUT(.clk(clk_tb), .rst_n(rst_n_tb), .div_clk(div_clk_tb));

    ////////////////////////////////////////////////////////
    ////////////////// Clock Generator  ////////////////////
    ////////////////////////////////////////////////////////

    always #(CLOCK_PERIOD/2) clk_tb = ~clk_tb;

    ////////////////////////////////////////////////////////
    /////////// Applying Stimulus on Inputs //////////////// 
    ////////////////////////////////////////////////////////

    initial begin
        // System Functions
        $dumpfile("Clk_Div.vcd");
        $dumpvars;

        // initialization
        initialize(); 
        check_out(); // After reset, div_clk should be 0
        repeat(6) begin // Check for 3 full cycles of div_clk
            $display("At time %0t", $time);
            repeat(1/(2*CLOCK_PERIOD*0.000_000_001)) begin
                @(negedge clk_tb);
                check_out();
            end
            $display("Toggling div_clk at time %0t", $time);
            // Toggle div_clk_tb every 0.5 second (for 50 MHz input clock and HALF_INPUT_FREQ = 25_000_000)
            div_clk_expec = ~div_clk_expec;
        end
        $display("No errors detected!");
        #10
        $stop;
    end

    ////////////////////////////////////////////////////////
    /////////////////////// TASKS //////////////////////////
    ////////////////////////////////////////////////////////

    /////////////// Signals Initialization //////////////////

    task initialize;
        begin
            clk_tb = 1'b1;
            div_clk_expec = 1'b0;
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
        begin
            // Check if the outputs match the expected values
            if(div_clk_tb !== div_clk_expec) begin
                $display("Test Case has failed at %0t", $time);
                #100
                $stop;
            end
        end
    endtask
endmodule