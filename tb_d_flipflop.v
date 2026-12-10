// D Flip-Flop Testbench
module tb_d_flipflop;
    reg D, clk;
    wire Q;

    d_flipflop uut (
        .D(D),
        .clk(clk),
        .Q(Q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("d_flipflop.vcd");
        $dumpvars(0, tb_d_flipflop);
        D = 0;
        #10 D = 1;
        #10 D = 0;
        #10 D = 1;
        #20 $finish;
    end
endmodule
