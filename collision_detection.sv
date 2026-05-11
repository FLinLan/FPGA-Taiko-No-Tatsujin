module collision_detection(
   input logic [9:0] x,
   input logic [8:0] y,
   input logic [7:0] r,
   input logic [7:0] g,
   input logic [7:0] b,
	input logic button_press,
	output logic collision
);
	logic in_region;
	 
   always_comb begin
		in_region = 1'b0;
// 		if (x > 0 && x < 50 && y > 200 && y < 250) begin
		if (x > 0 && x < 60 && y > 210 && y < 270) begin		         
			if (r != 8'h00) begin
				in_region = 1'b1;
			end
        end
	end

   assign collision = in_region && button_press;
   
endmodule
