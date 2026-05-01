//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);

wire [5:0] stopwatch_state;

//bit i toggles when all of the below bits are 1
assign stopwatch_state[0] = ~state[0];
assign stopwatch_state[1] = state[1] ^ state[0];
assign stopwatch_state[2] = state[2] ^ (state[1] & state[0]);
assign stopwatch_state[3] = state[3] ^ (state[2]& state[1] & state[0]);
assign stopwatch_state[4] = state[4] ^ (state[3] & state[2] & state[1] & state[0]);
assign stopwatch_state[5] = state[5] ^ (state[4] & state[3] & state[2] & state[1] & state[0]);

wire [5:0] next_state;

assign next_state = en ? (state == 6'd59 ? 6'd0 : stopwatch_state) : state;

//Reset is asynchronous, gives a cleaner power-on and reset behavior for the FPGA
always @ (posedge clk, posedge rst) begin
    if (rst == 1'b1) begin
        state <= 6'd0;
    end else begin
        state <= next_state; 
    end
end

endmodule




