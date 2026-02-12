// red 3 secs
// red yellow 1 sec
// green 3 secs
// yello 1 sec 
module traffic_signal(input logic rst, clk, output logic red, output logic yellow, output logic green);

typedef enum logic [2:0]{s0,s1,s2,s3,s4,s5,s6,s7} state;
state current_state, next_state;

logic [2:0] lights;
assign {red,yellow,green} = lights;



// State register (sequential logic)
always_ff @(posedge clk) begin
    if(rst) current_state <= s0;
    else current_state <= next_state;
end

// Next state and output logic (combinational)
always_comb begin

case(current_state) 
s0: begin lights= 3'b100; next_state = s1; end
s1: begin lights= 3'b100; next_state = s2; end
s2: begin lights= 3'b100; next_state = s3; end
s3: begin lights= 3'b110; next_state = s4; end
s4: begin lights= 3'b001; next_state = s5; end
s5: begin lights= 3'b001; next_state = s6; end
s6: begin lights= 3'b001; next_state = s7; end
s7: begin lights= 3'b010; next_state = s0; end
default: begin lights = 3'b000; next_state = s0; end	
endcase

end
endmodule

module traffic_signal_tb();
reg clk,rst;
wire red, yellow, green;

traffic_signal dut(
.rst(rst),
.clk(clk),
.red(red),
.yellow(yellow),
.green(green));

always #5 clk =~clk;
initial begin
clk = 0;
rst = 1; #10
rst = 0;
repeat (20) @(posedge clk);

$finish;
end
endmodule