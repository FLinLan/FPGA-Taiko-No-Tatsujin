module taiko_game(
    input logic clk
    ,input logic reset
    ,input logic start
    ,input logic end_signal
    ,output logic game_start_signal
    ,output logic display_title_signal
    ,output logic display_end_signal
);


typedef enum logic [2:0] {
    IDLE,
    GAME_START,
    GAME_END
} state_t;


state_t state, next_state;


always_ff @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end


always_comb begin
    next_state = state;
    game_start_signal = 0;
    display_title_signal = 0;
    display_end_signal = 0;

    case (state)
        IDLE: begin
            display_title_signal = 1;
            if (start) begin
                next_state = GAME_START;
            end
        end

        GAME_START: begin
            game_start_signal = 1;
            if (end_signal) begin
                next_state = GAME_END;
            end
        end

        GAME_END: begin
            display_end_signal = 1;
        end
        default: begin
            next_state = state;
        end
    endcase
end


endmodule 
