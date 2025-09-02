`timescale 1ns / 1ps

module moore_0110_detect_tb();
    logic    clk, rstn;
    logic    in_bit;
    logic    detect;
      
    logic [31:0] bit_stream;
    integer bit_index;
       
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    moore_0110_detect dut (
    .clk(clk),
    .rstn(rstn),
    .in_bit(in_bit),
    .detect(detect)
    );
    
    initial begin
        rstn   = 0;
        in_bit = 0;
        bit_stream = 32'b00110101100110011010110110100101;
        
        #10 rstn = 1;
        #10;
        
        for (bit_index = 0; bit_index <= 31; bit_index++) begin
            in_bit = bit_stream[bit_index];
            
            @(posedge clk);
            #1;
            $display("time= %0t, detect= %b", $time, detect);
            if (detect) begin
                #1 rstn = 0;
                #9 rstn = 1;
            end
        end    
    end
    
    initial begin
         $dumpfile("moore_0110_detect_tb.vcd");
         $dumpvars(0,moore_0110_detect_tb);
    end
        
endmodule
