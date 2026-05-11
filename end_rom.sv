module end_rom(
    input logic clk,
    input logic [9:0] address,
    output logic [639:0] data
);

    logic [639:0] rom [0:479];

    initial begin
        $readmemh("end_screen.hex", rom);
    end
    
    always_ff @(posedge clk) begin
        data <= rom[address];
    end

endmodule