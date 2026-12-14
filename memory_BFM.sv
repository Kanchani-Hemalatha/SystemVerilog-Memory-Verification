
//================================================================================================
//                                  MEMORY BFM CLASS DEFINITION
//================================================================================================

class memory_bfm;

    //--------------------------------------------------------------------------------------------
    //                                  TRANSACTION AND INTERFACE DECLARATION
    //--------------------------------------------------------------------------------------------

    memory_tx tx;

    virtual memory_interface vif;

    //--------------------------------------------------------------------------------------------
    //                                  BFM CONSTRUCTOR
    //--------------------------------------------------------------------------------------------

    function new();

        vif = top.pif;

    endfunction

    //--------------------------------------------------------------------------------------------
    //                                  BFM RUN TASK
    //--------------------------------------------------------------------------------------------

    task run();

        $display("\t--> Inside the Run_task of MEMORY_BFM");

        forever begin

            // Get transaction from Generator
            memory_common::gen2bfm.get(tx);

            // Drive transaction to DUT
            drive_tx(tx);

            // Display transaction details based on verbosity
            if (memory_common::verbocity >= MEDIUM)
                tx.print("MEMORY_BFM");

            // Deassert valid signal
            vif.valid_i = 1'b0;

        end

    endtask

    //--------------------------------------------------------------------------------------------
    //                                  DRIVE TRANSACTION TASK
    //--------------------------------------------------------------------------------------------

    task drive_tx(memory_tx tx);

        // Wait for BFM clocking block event
        @(vif.bfm_cb);

        // Assert valid signal
        vif.valid_i = 1'b1;

        // Wait until DUT asserts ready
        wait (vif.bfm_cb.ready_o == 1'b1);

        // Drive transaction control and address signals
        vif.bfm_cb.wr_rd_i <= tx.wr_rd;
        vif.bfm_cb.addr_i  <= tx.addr;

        // Drive write data for WRITE operation
        if (tx.wr_rd == 1)
            vif.bfm_cb.wdata_i <= tx.wdata;
        else
            vif.bfm_cb.wdata_i <= 1'b0;

        // Wait for the next clocking block event
        @(vif.bfm_cb);

        // Capture read data for READ operation
        if (tx.wr_rd == 0) begin

            tx.rdata = vif.bfm_cb.rdata_o;
            tx.wdata <= 0;

        end

        // Clear read data for WRITE operation
        else
            tx.rdata <= 0;

        // Wait for the next clocking block event
        @(vif.bfm_cb);

        // Deassert and clear interface signals
        vif.bfm_cb.valid_i <= 1'b0;
        vif.bfm_cb.addr_i  <= 1'b0;
        vif.bfm_cb.wr_rd_i <= 1'b0;
        vif.bfm_cb.wdata_i <= 1'b0;

    endtask

endclass // memory_bfm

//================================================================================================
//                                  END OF MEMORY BFM CLASS
//================================================================================================
