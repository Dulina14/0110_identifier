`timescale 1ns / 1ps
module moore_0110_detect(
    input  clk, rstn,
    input  logic  in_bit,
    output logic  detect
    );
    
    typedef enum logic [2:0] {
        A, // Initial State
        B, // 0
        C, // 01
        D, // 011
        E  // 0110 - Detection state
    } state_t;
    
    state_t current_state, next_state;
    
    // State register
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            current_state <= A;
        end else begin
            current_state <= next_state;
        end
    end
    
    // Next state logic
    always_comb begin
        case(current_state)
            A: begin
                if (in_bit) begin
                    next_state = A;  // Stay in initial state on '1'
                end else begin
                    next_state = B;  // Go to state B on '0'
                end
            end
             
            B: begin
                if (in_bit) begin
                    next_state = C;  // Go to state C on '1' (sequence: 01)
                end else begin
                    next_state = B;  // Stay in state B on '0' (still have leading '0')
                end
            end
            
            C: begin
                if (in_bit) begin
                    next_state = D;  // Go to state D on '1' (sequence: 011)
                end else begin
                    next_state = B;  // Go back to state B on '0' (new potential start)
                end
            end
            
            D: begin
                if (in_bit) begin
                    next_state = A;  // Go back to initial on '1'
                end else begin
                    next_state = E;  // Complete sequence on '0' (sequence: 0110)
                end
            end
            
            E: begin
                detect = 1'b1;
                
                if (in_bit) begin
                    next_state = C;  // On '1', we have "01" from the last "10"
                end else begin
                    next_state = B;  // On '0', start new potential sequence
                end
            end
            
            default: begin
                next_state = current_state;
                detect     = 1'b0;
            end
        endcase
    end
    
endmodule