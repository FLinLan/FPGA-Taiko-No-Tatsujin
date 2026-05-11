localparam MAX_FRAMES = 130;
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, LEDR, SW,
                CLOCK_50, VGA_R, VGA_G, VGA_B, VGA_BLANK_N, VGA_CLK, VGA_HS, VGA_SYNC_N, VGA_VS);
    output logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    output logic [9:0] LEDR;
    input logic [3:0] KEY;
    input logic [9:0] SW;
    
    input CLOCK_50;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_BLANK_N;
    output VGA_CLK;
    output VGA_HS;
    output VGA_SYNC_N;
    output VGA_VS;

    logic reset;
    logic [9:0] x;
    logic [8:0] y;
    logic [7:0] r, g, b;
    
    logic [639:0] start_screen;
    logic [639:0] end_screen;
    logic [9:0] start_address;
    logic [9:0] end_address;
    
    start_rom start_rom_inst(.clk(CLOCK_50), .address(start_address), .data(start_screen));
    end_rom end_rom_inst(.clk(CLOCK_50), .address(end_address), .data(end_screen));
    
    video_driver #(.WIDTH(640), .HEIGHT(480))
        v1 (.CLOCK_50, .reset, .x, .y, .r, .g, .b,
            .VGA_R, .VGA_G, .VGA_B, .VGA_BLANK_N,
            .VGA_CLK, .VGA_HS, .VGA_SYNC_N, .VGA_VS);
        
    logic [31:0] divided_clocks;
    logic div_clk;
    
    clock_divider cd (
        .clock          (CLOCK_50),
        .divided_clocks (divided_clocks)
    );
    
    assign div_clk = divided_clocks[24];    
    
    logic reset_meta, reset_sync;
    always_ff @(posedge CLOCK_50) begin
        reset_meta <= ~KEY[0];    // Stage-1: may go metastable here
        reset_sync <= reset_meta; // Stage-2: almost guaranteed settled
    end
    
    // Synchronizer and edge detector for key press
    logic meta_key, sync_key, prev_sync_key;
    always_ff @(posedge CLOCK_50) begin
        meta_key <= ~KEY[3];       // Stage-1: may go metastable here
        sync_key <= meta_key;      // Stage-2: almost guaranteed settled
        prev_sync_key <= sync_key; // Store previous state for edge detection
    end
    
    //ctrl inputs
    logic start_pulse;
    logic end_signal;

    //ctrl outputs
    logic game_start_signal;
    logic display_title_signal;
    logic display_end_signal;
    logic start_signal;

    //stable key press 
    always_ff @(posedge CLOCK_50) begin
       start_signal <= ~KEY[2];
       start_pulse <= start_signal;
    end


    taiko_game taiko_game_inst(
        .clk(CLOCK_50),
        .reset(reset_sync),
        .start(start_pulse),
        .end_signal(end_signal),
        .game_start_signal(game_start_signal),
        .display_title_signal(display_title_signal),
        .display_end_signal(display_end_signal)
    );
    
    logic key_press;
    assign key_press = sync_key & ~prev_sync_key; // Rising edge detection
    
    logic collision;
    logic prev_div_clk;
    logic vsync_d;
    
    logic [15:0] frame_counter;
    logic [15:0] frame;
    music_rom #(.DATA_WIDTH(16), .ADDR_WIDTH(16)) mr (.clk(CLOCK_50), .addr(frame_counter), .data(frame));
    
    assign collision = (frame[15] || frame[14]) & key_press; // Collision on key press edge
    
    // Frame reading logic
    always_ff @(posedge CLOCK_50) begin
        if (reset_sync) begin
            prev_div_clk <= 1'b0;
            frame_counter <= 16'b0;
        end else begin
            if (~prev_div_clk & divided_clocks[22] & ~display_title_signal & ~display_end_signal & game_start_signal) begin // Rising edge of divided_clocks[22]
                frame_counter <= frame_counter + 1;
            end
            prev_div_clk <= divided_clocks[22];
        end
        vsync_d <= VGA_VS; // Retain vsync_d update if needed elsewhere
    end
    
    logic [7:0] count;
    counter_decimal counter (
        .clk(CLOCK_50),
        .reset(reset_sync),
        .collision(collision),
        .count(count)
    );    
    
	always_comb begin
	    start_address = 9'b0;
        end_address = 9'b0;
        if(game_start_signal) begin

            //rgb logic for gameplay
            r = 8'h00;
            g = 8'h00;
            b = 8'h00;
            
            // 2) only turn red when y in range *and* some frame[i] & x span hit
            if (y >= 220 && y <= 260) begin
                for (int i = 0; i < 16; i++) begin
                        if (frame[i] && (x >= i*40) && (x < (i+1)*40)) begin// make each square exactly 40px wide ) begin
                            r = 8'hFF;
                        end  
                end
            end
            
            // defining a green hitbox region
            if (x > 0 && x < 60 && y > 210 && y < 270) begin
                r = 8'h00;
                g = 8'hFF;
                b = 8'h00;
            end
            
            // defining a green hitbox region
            if (y >= 0 && y < 20) begin
                r = 8'hFF;
                g = 8'hA5;
                b = 8'h00;
            end
            
            // defining a green hitbox region
            if (y >= 460 && y < 480) begin
                r = 8'hFF;
                g = 8'hA5;
                b = 8'h00;
            end
        end
        else if(display_title_signal) begin
            start_address = y;
            if(start_screen[639-x]) begin
                r = 8'hFF;
                g = 8'hA5;
                b = 8'h00;
            end
            else begin
                r = 8'h00;
                g = 8'h00;
                b = 8'h00;
            end
        end
        else if(display_end_signal) begin
            //rgb logic for end screen
            end_address = y;
            if(end_screen[639-x]) begin
                r = 8'hFF;
                g = 8'hA5;
                b = 8'h00;
            end
            else begin
                r = 8'h00;
                g = 8'h00;
                b = 8'h00;
            end
        end
        else begin
            //rgb logic default, should not happen
            r = 8'h00;
            g = 8'h00;
            b = 8'h00;
        end
	end
    
    // Instantiate seg7_decimal to drive two 7-segment displays
    seg7_decimal seg (
        .num(count),
        .leds_tens(HEX1),
        .leds_units(HEX0)
    );
    
    // Placeholder assignments for unused outputs
    assign HEX2 = 7'b1111111;
    assign HEX3 = 7'b1111111;
    assign HEX4 = 7'b1111111;
    assign HEX5 = 7'b1111111;
    // assign LEDR = 10'b0;
    
    assign end_signal = (frame_counter >= MAX_FRAMES);
    
endmodule  // DE1_SoC