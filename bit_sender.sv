`timescale 1ns / 1ps

module bit_sender(
    input clk, rstn,
    output logic in_bit
    );
    
    logic [31:0] bit_stream = 32'b00110101100110011010110110100101;
    
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            in_bit    <= bit_stream[0]; 
        end else begin
            bit_stream <= bit_stream >> 1;
            in_bit    <= bit_stream [0];
        end
    end
        
endmodule
