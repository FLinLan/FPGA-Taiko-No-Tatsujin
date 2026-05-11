module music_rom
#(
    parameter DATA_WIDTH = 16,
    parameter ADDR_WIDTH = 16
)
(
    input logic clk
    ,input logic [ADDR_WIDTH-1:0] addr
    ,output logic [DATA_WIDTH-1:0] data

);

    logic [DATA_WIDTH-1:0] rom_array [0:2**ADDR_WIDTH-1];

    initial begin
        $readmemh("twinkle_frames.hex", rom_array);
    end

    always_ff @(posedge clk) begin
        data <= rom_array[addr];
    end
    
endmodule
