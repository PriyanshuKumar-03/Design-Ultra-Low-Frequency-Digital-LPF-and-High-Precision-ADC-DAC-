module frequency_controller (
    input  logic [2:0] mode_sel,
    input  logic [1:0] slope_sel,

    output logic [3:0] SHIFT,
    output logic       use_slow_ce
);

always_comb begin

    // Default values
    SHIFT       = 4'd4;
    use_slow_ce = 1'b0;

    case (mode_sel)

        // Mode 0: fs = 1 kHz, target ? 10 Hz
        3'd0: begin
            use_slow_ce = 1'b0;

            case (slope_sel)
                2'b00: SHIFT = 4'd4;   
                2'b01: SHIFT = 4'd3;  
                2'b10: SHIFT = 4'd3;   
                default: SHIFT = 4'd4;
            endcase
        end

        // Mode 1: fs = 1 kHz, target ? 1 Hz
        3'd1: begin
            use_slow_ce = 1'b0;

            case (slope_sel)
                2'b00: SHIFT = 4'd7;   
                2'b01: SHIFT = 4'd7;  
                2'b10: SHIFT = 4'd6; 
                default: SHIFT = 4'd7;
            endcase
        end

        // Mode 2: fs = 1 kHz, target ? 0.1 Hz
        3'd2: begin
            use_slow_ce = 1'b0;

            case (slope_sel)
                2'b00: SHIFT = 4'd11;  
                2'b01: SHIFT = 4'd10;  
                2'b10: SHIFT = 4'd10; 
                default: SHIFT = 4'd11;
            endcase
        end

        // Mode 3: fs = 100 Hz, target ? 0.01 Hz
        3'd3: begin
            use_slow_ce = 1'b1;

            case (slope_sel)
                2'b00: SHIFT = 4'd11;  
                2'b01: SHIFT = 4'd10;  
                2'b10: SHIFT = 4'd10;  
                default: SHIFT = 4'd11;
            endcase
        end

        // Mode 4: fs = 100 Hz, target ? 0.001 Hz
        3'd4: begin
            use_slow_ce = 1'b1;

            case (slope_sel)
                2'b00: SHIFT = 4'd14;  
                2'b01: SHIFT = 4'd13;  
                2'b10: SHIFT = 4'd13;  
                default: SHIFT = 4'd14;
            endcase
        end

        default: begin
            SHIFT       = 4'd4;
            use_slow_ce = 1'b0;
        end

    endcase
end

endmodulex
