// T Flip-Flop Testbench
module tb_t_flipflop;
    reg T;
    reg clk;
    reg reset;
    wire Q;

    t_flipflop uut (
        .T(T),
        .clk(clk),
        .reset(reset),
        .Q(Q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("t_flipflop.vcd");
        $dumpvars(0, tb_t_flipflop);
        reset = 1;
        T = 0;
        #10 reset = 0;
        #10 T = 1;
        #20 T = 0;
        #10 T = 1;
        #20 T = 0;
        #10 T = 1;
        #20 $finish;
    end
endmodule
