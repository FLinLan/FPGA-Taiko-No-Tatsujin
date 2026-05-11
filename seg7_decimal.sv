module seg7_decimal (
    input  logic [7:0] num,           // Input number (0 to 99)
    output logic [6:0] leds_tens,     // 7-segment output for tens digit
    output logic [6:0] leds_units     // 7-segment output for units digit
);
    // Single case statement for all numbers 0 to 99
    always_comb
        case (num)
            //       Light: 6543210
            8'd0:  begin leds_tens = 7'b1000000; leds_units = 7'b1000000; end // 00
            8'd1:  begin leds_tens = 7'b1000000; leds_units = 7'b1111001; end // 01
            8'd2:  begin leds_tens = 7'b1000000; leds_units = 7'b0100100; end // 02
            8'd3:  begin leds_tens = 7'b1000000; leds_units = 7'b0110000; end // 03
            8'd4:  begin leds_tens = 7'b1000000; leds_units = 7'b0011001; end // 04
            8'd5:  begin leds_tens = 7'b1000000; leds_units = 7'b0010010; end // 05
            8'd6:  begin leds_tens = 7'b1000000; leds_units = 7'b0000010; end // 06
            8'd7:  begin leds_tens = 7'b1000000; leds_units = 7'b1111000; end // 07
            8'd8:  begin leds_tens = 7'b1000000; leds_units = 7'b0000000; end // 08
            8'd9:  begin leds_tens = 7'b1000000; leds_units = 7'b0010000; end // 09
            8'd10: begin leds_tens = 7'b1111001; leds_units = 7'b1000000; end // 10
            8'd11: begin leds_tens = 7'b1111001; leds_units = 7'b1111001; end // 11
            8'd12: begin leds_tens = 7'b1111001; leds_units = 7'b0100100; end // 12
            8'd13: begin leds_tens = 7'b1111001; leds_units = 7'b0110000; end // 13
            8'd14: begin leds_tens = 7'b1111001; leds_units = 7'b0011001; end // 14
            8'd15: begin leds_tens = 7'b1111001; leds_units = 7'b0010010; end // 15
            8'd16: begin leds_tens = 7'b1111001; leds_units = 7'b0000010; end // 16
            8'd17: begin leds_tens = 7'b1111001; leds_units = 7'b1111000; end // 17
            8'd18: begin leds_tens = 7'b1111001; leds_units = 7'b0000000; end // 18
            8'd19: begin leds_tens = 7'b1111001; leds_units = 7'b0010000; end // 19
            8'd20: begin leds_tens = 7'b0100100; leds_units = 7'b1000000; end // 20
            8'd21: begin leds_tens = 7'b0100100; leds_units = 7'b1111001; end // 21
            8'd22: begin leds_tens = 7'b0100100; leds_units = 7'b0100100; end // 22
            8'd23: begin leds_tens = 7'b0100100; leds_units = 7'b0110000; end // 23
            8'd24: begin leds_tens = 7'b0100100; leds_units = 7'b0011001; end // 24
            8'd25: begin leds_tens = 7'b0100100; leds_units = 7'b0010010; end // 25
            8'd26: begin leds_tens = 7'b0100100; leds_units = 7'b0000010; end // 26
            8'd27: begin leds_tens = 7'b0100100; leds_units = 7'b1111000; end // 27
            8'd28: begin leds_tens = 7'b0100100; leds_units = 7'b0000000; end // 28
            8'd29: begin leds_tens = 7'b0100100; leds_units = 7'b0010000; end // 29
            8'd30: begin leds_tens = 7'b0110000; leds_units = 7'b1000000; end // 30
            8'd31: begin leds_tens = 7'b0110000; leds_units = 7'b1111001; end // 31
            8'd32: begin leds_tens = 7'b0110000; leds_units = 7'b0100100; end // 32
            8'd33: begin leds_tens = 7'b0110000; leds_units = 7'b0110000; end // 33
            8'd34: begin leds_tens = 7'b0110000; leds_units = 7'b0011001; end // 34
            8'd35: begin leds_tens = 7'b0110000; leds_units = 7'b0010010; end // 35
            8'd36: begin leds_tens = 7'b0110000; leds_units = 7'b0000010; end // 36
            8'd37: begin leds_tens = 7'b0110000; leds_units = 7'b1111000; end // 37
            8'd38: begin leds_tens = 7'b0110000; leds_units = 7'b0000000; end // 38
            8'd39: begin leds_tens = 7'b0110000; leds_units = 7'b0010000; end // 39
            8'd40: begin leds_tens = 7'b0011001; leds_units = 7'b1000000; end // 40
            8'd41: begin leds_tens = 7'b0011001; leds_units = 7'b1111001; end // 41
            8'd42: begin leds_tens = 7'b0011001; leds_units = 7'b0100100; end // 42
            8'd43: begin leds_tens = 7'b0011001; leds_units = 7'b0110000; end // 43
            8'd44: begin leds_tens = 7'b0011001; leds_units = 7'b0011001; end // 44
            8'd45: begin leds_tens = 7'b0011001; leds_units = 7'b0010010; end // 45
            8'd46: begin leds_tens = 7'b0011001; leds_units = 7'b0000010; end // 46
            8'd47: begin leds_tens = 7'b0011001; leds_units = 7'b1111000; end // 47
            8'd48: begin leds_tens = 7'b0011001; leds_units = 7'b0000000; end // 48
            8'd49: begin leds_tens = 7'b0011001; leds_units = 7'b0010000; end // 49
            8'd50: begin leds_tens = 7'b0010010; leds_units = 7'b1000000; end // 50
            8'd51: begin leds_tens = 7'b0010010; leds_units = 7'b1111001; end // 51
            8'd52: begin leds_tens = 7'b0010010; leds_units = 7'b0100100; end // 52
            8'd53: begin leds_tens = 7'b0010010; leds_units = 7'b0110000; end // 53
            8'd54: begin leds_tens = 7'b0010010; leds_units = 7'b0011001; end // 54
            8'd55: begin leds_tens = 7'b0010010; leds_units = 7'b0010010; end // 55
            8'd56: begin leds_tens = 7'b0010010; leds_units = 7'b0000010; end // 56
            8'd57: begin leds_tens = 7'b0010010; leds_units = 7'b1111000; end // 57
            8'd58: begin leds_tens = 7'b0010010; leds_units = 7'b0000000; end // 58
            8'd59: begin leds_tens = 7'b0010010; leds_units = 7'b0010000; end // 59
            8'd60: begin leds_tens = 7'b0000010; leds_units = 7'b1000000; end // 60
            8'd61: begin leds_tens = 7'b0000010; leds_units = 7'b1111001; end // 61
            8'd62: begin leds_tens = 7'b0000010; leds_units = 7'b0100100; end // 62
            8'd63: begin leds_tens = 7'b0000010; leds_units = 7'b0110000; end // 63
            8'd64: begin leds_tens = 7'b0000010; leds_units = 7'b0011001; end // 64
            8'd65: begin leds_tens = 7'b0000010; leds_units = 7'b0010010; end // 65
            8'd66: begin leds_tens = 7'b0000010; leds_units = 7'b0000010; end // 66
            8'd67: begin leds_tens = 7'b0000010; leds_units = 7'b1111000; end // 67
            8'd68: begin leds_tens = 7'b0000010; leds_units = 7'b0000000; end // 68
            8'd69: begin leds_tens = 7'b0000010; leds_units = 7'b0010000; end // 69
            8'd70: begin leds_tens = 7'b1111000; leds_units = 7'b1000000; end // 70
            8'd71: begin leds_tens = 7'b1111000; leds_units = 7'b1111001; end // 71
            8'd72: begin leds_tens = 7'b1111000; leds_units = 7'b0100100; end // 72
            8'd73: begin leds_tens = 7'b1111000; leds_units = 7'b0110000; end // 73
            8'd74: begin leds_tens = 7'b1111000; leds_units = 7'b0011001; end // 74
            8'd75: begin leds_tens = 7'b1111000; leds_units = 7'b0010010; end // 75
            8'd76: begin leds_tens = 7'b1111000; leds_units = 7'b0000010; end // 76
            8'd77: begin leds_tens = 7'b1111000; leds_units = 7'b1111000; end // 77
            8'd78: begin leds_tens = 7'b1111000; leds_units = 7'b0000000; end // 78
            8'd79: begin leds_tens = 7'b1111000; leds_units = 7'b0010000; end // 79
            8'd80: begin leds_tens = 7'b0000000; leds_units = 7'b1000000; end // 80
            8'd81: begin leds_tens = 7'b0000000; leds_units = 7'b1111001; end // 81
            8'd82: begin leds_tens = 7'b0000000; leds_units = 7'b0100100; end // 82
            8'd83: begin leds_tens = 7'b0000000; leds_units = 7'b0110000; end // 83
            8'd84: begin leds_tens = 7'b0000000; leds_units = 7'b0011001; end // 84
            8'd85: begin leds_tens = 7'b0000000; leds_units = 7'b0010010; end // 85
            8'd86: begin leds_tens = 7'b0000000; leds_units = 7'b0000010; end // 86
            8'd87: begin leds_tens = 7'b0000000; leds_units = 7'b1111000; end // 87
            8'd88: begin leds_tens = 7'b0000000; leds_units = 7'b0000000; end // 88
            8'd89: begin leds_tens = 7'b0000000; leds_units = 7'b0010000; end // 89
            8'd90: begin leds_tens = 7'b0010000; leds_units = 7'b1000000; end // 90
            8'd91: begin leds_tens = 7'b0010000; leds_units = 7'b1111001; end // 91
            8'd92: begin leds_tens = 7'b0010000; leds_units = 7'b0100100; end // 92
            8'd93: begin leds_tens = 7'b0010000; leds_units = 7'b0110000; end // 93
            8'd94: begin leds_tens = 7'b0010000; leds_units = 7'b0011001; end // 94
            8'd95: begin leds_tens = 7'b0010000; leds_units = 7'b0010010; end // 95
            8'd96: begin leds_tens = 7'b0010000; leds_units = 7'b0000010; end // 96
            8'd97: begin leds_tens = 7'b0010000; leds_units = 7'b1111000; end // 97
            8'd98: begin leds_tens = 7'b0010000; leds_units = 7'b0000000; end // 98
            8'd99: begin leds_tens = 7'b0010000; leds_units = 7'b0010000; end // 99
            default: begin leds_tens = 7'b1111111; leds_units = 7'b1111111; end // Off for invalid
        endcase
endmodule