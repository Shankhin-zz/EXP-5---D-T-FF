// T Flip-Flop Design File
module t_flipflop (
    input T,
    input clk,
    input reset,
    output reg Q
);
    always @(posedge clk or posedge reset)
    begin
        if (reset)
            Q <= 1'b0;
        else if (T == 1'b1)
            Q <= ~Q;
        else
            Q <= Q;
    end
endmodule
