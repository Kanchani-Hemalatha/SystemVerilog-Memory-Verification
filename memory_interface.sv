
//================================================================================================
//                                  MEMORY INTERFACE DEFINITION
//================================================================================================

interface memory_interface(input reg clk_i, rst_i);

    //--------------------------------------------------------------------------------------------
    //                                  SIGNAL DECLARATION
    //--------------------------------------------------------------------------------------------

    logic wr_rd_i;
    logic valid_i;

    logic [ADDR_WIDTH-1:0] addr_i;
    logic [WIDTH-1:0]      wdata_i;
    logic [WIDTH-1:0]      rdata_o;

    logic ready_o;

    //--------------------------------------------------------------------------------------------
    //                                  BFM CLOCKING BLOCK
    //--------------------------------------------------------------------------------------------

    // Clocking block used by BFM to drive DUT inputs and sample DUT outputs

    clocking bfm_cb @(posedge clk_i);

        default input #0 output #1;

        // DUT Output Signals
        input ready_o;
        input rdata_o;

        // DUT Input Signals
        output wr_rd_i;
        output valid_i;
        output addr_i;
        output wdata_i;

    endclocking

    //--------------------------------------------------------------------------------------------
    //                                  MONITOR CLOCKING BLOCK
    //--------------------------------------------------------------------------------------------

    // Clocking block used by monitor to sample DUT interface signals

    clocking mon_cb @(posedge clk_i);

        default input #1;

        // DUT Output Signals
        input ready_o;
        input rdata_o;

        // DUT Input Signals
        input wr_rd_i;
        input valid_i;
        input addr_i;
        input wdata_i;

    endclocking

endinterface // memory_interface

//================================================================================================
//                                  END OF MEMORY INTERFACE
//================================================================================================
