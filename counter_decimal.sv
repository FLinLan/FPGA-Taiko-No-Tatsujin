module counter_decimal (
    input  logic       clk,         // 50 MHz clock
    input  logic       reset,       // Synchronous reset
    input  logic       collision,   // Collision signal to increment
    output logic [7:0] count
);
    logic [7:0] temp_logic;
    
    // Counter logic: increment on collision, reset on reset_sync, wrap at 99
    always_ff @(posedge clk) begin
        if (reset) begin
            temp_logic <= 8'd0;
        end else if (collision) begin
            temp_logic <= temp_logic + 8'd1;
        end
    end
    
    assign count = temp_logic;
endmodule
