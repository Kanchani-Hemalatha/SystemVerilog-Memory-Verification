
//================================================================================================
//                                  MEMORY MODULE DEFINITION
//================================================================================================

module memory(clk_i, rst_i, wr_rd_i, addr_i, wdata_i, rdata_o, valid_i, ready_o);

    //--------------------------------------------------------------------------------------------
    //                                  PARAMETER DECLARATION
    //--------------------------------------------------------------------------------------------

    parameter WIDTH      = 08;
    parameter DEPTH      = 16;
    parameter ADDR_WIDTH = $clog2(DEPTH);

    //--------------------------------------------------------------------------------------------
    //                                  INPUT / OUTPUT DECLARATION
    //--------------------------------------------------------------------------------------------

    input clk_i, rst_i, wr_rd_i, valid_i;
    input [ADDR_WIDTH-1:0] addr_i;
    input [WIDTH-1:0] wdata_i;

    output reg [WIDTH-1:0] rdata_o;
    output reg ready_o;

    //--------------------------------------------------------------------------------------------
    //                                  INTERNAL MEMORY DECLARATION
    //--------------------------------------------------------------------------------------------

    integer i;
    reg [WIDTH-1:0] mem [DEPTH-1:0];

    //--------------------------------------------------------------------------------------------
    //                                  MEMORY READ / WRITE OPERATION
    //--------------------------------------------------------------------------------------------

    always @(posedge clk_i) begin

        // Synchronous Active-High Reset
        if (rst_i == 1) begin
            rdata_o = 0;
            ready_o = 0;

            for (i = 0; i < DEPTH; i = i + 1)
                mem[i] = 0;
        end

        else begin

            if (valid_i == 1) begin
                ready_o = 1;

                // Write Operation
                if (wr_rd_i == 1)
                    mem[addr_i] = wdata_i;

                // Read Operation
                else
                    rdata_o = mem[addr_i];
            end

            else
                ready_o = 0;

        end
    end

endmodule // memory

//================================================================================================
//                                  END OF MEMORY MODULE
//================================================================================================
