
//================================================================================================
//                                  MEMORY MONITOR CLASS DEFINITION
//================================================================================================

class memory_monitor;

    //--------------------------------------------------------------------------------------------
    //                                  TRANSACTION AND INTERFACE DECLARATION
    //--------------------------------------------------------------------------------------------

    memory_tx tx;

    virtual memory_interface vif;

    //--------------------------------------------------------------------------------------------
    //                                  MONITOR CONSTRUCTOR
    //--------------------------------------------------------------------------------------------

    function new();

        vif = top.pif;

    endfunction

    //--------------------------------------------------------------------------------------------
    //                                  MONITOR RUN TASK
    //--------------------------------------------------------------------------------------------

    task run();

        if (memory_common::verbocity >= HIGH)
            $display("\t--> Inside the Run_task of MEMORY_MONITOR");

        forever begin

            // Wait for Monitor Clocking Block Event
            @(vif.mon_cb);

            // Create a New Transaction Object
            tx = new();

            // Check for Valid Transaction
            if (vif.mon_cb.valid_i == 1 && vif.mon_cb.ready_o == 1) begin

                // Capture Transaction Control Information
                tx.wr_rd = vif.mon_cb.wr_rd_i;
                tx.addr  = vif.mon_cb.addr_i;

                // Capture Write Data
                if (vif.mon_cb.wr_rd_i == 1)
                    tx.wdata = vif.mon_cb.wdata_i;
                else
                    tx.wdata = 0;

                // Capture Read Data
                if (vif.mon_cb.wr_rd_i == 0) begin

                    @(vif.mon_cb);
                    tx.rdata = vif.mon_cb.rdata_o;

                end

                // Display Monitored Transaction
                tx.print("MEMORY_MONITOR");

                // Send Transaction to Scoreboard
                memory_common::mon2sbd.put(tx);

                // Send Transaction to Coverage
                memory_common::mon2cov.put(tx);

            end

        end

    endtask

endclass // memory_monitor

//================================================================================================
//                                  END OF MEMORY MONITOR CLASS
//================================================================================================
