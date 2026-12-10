// gedit shift_reg.v
module shift_reg (
    input  wire       clk,  // clock
    input  wire       rst,  // asynchronous active-high reset
    input  wire       sin,  // serial input
    output wire       sout, // serial output (MSB, about to shift out)
    output reg  [3:0] Q     // parallel output
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            Q <= 4'b0000;
        else
            Q <= {Q[2:0], sin}; // shift left, sin enters at LSB
    end

    assign sout = Q[3];
endmodule
