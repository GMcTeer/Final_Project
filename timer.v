//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,              //ASYNC RESET
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output reg [5:0] state     //6-bits to represent the highest number 59
);
// 6 bit down counter logic
wire [5:0] timer_state;

//bit i toggles when all lower bits are 0
assign timer_state[0] = ~state[0]; // toggle every time
assign timer_state[1] = state[1] ^ ~state[0]; // toggle when bit 0 is 0
assign timer_state[2] = state[2] ^ (~state[1] & ~state[0]);
assign timer_state[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
assign timer_state[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
assign timer_state[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

wire [5:0] next_state;

//next-state mux 
assign next_state = load ? load_value : (en ? (state > 6'd0 ? timer_state : state) : state);                  

always @ (posedge clk, posedge rst)begin
    if (rst == 1'b1) begin
        state <= 6'd0;
    end else begin
        state <= next_state; 
    end
end


endmodule