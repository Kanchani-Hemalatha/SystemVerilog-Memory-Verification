
//================================================================================================
//                                  MEMORY TOP MODULE DEFINITION
//================================================================================================

module top;

    //--------------------------------------------------------------------------------------------
    //                                  SIGNAL DECLARATION
    //--------------------------------------------------------------------------------------------

    reg clk_i, rst_i;

    //--------------------------------------------------------------------------------------------
    //                                  INTERFACE INSTANTIATION
    //--------------------------------------------------------------------------------------------

    memory_interface pif(clk_i, rst_i);

    //--------------------------------------------------------------------------------------------
    //                                  ENVIRONMENT HANDLE
    //--------------------------------------------------------------------------------------------

    memory_environment env;

    //--------------------------------------------------------------------------------------------
    //                                  DUT INSTANTIATION
    //--------------------------------------------------------------------------------------------

    memory #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) dut (
        .clk_i   (pif.clk_i),
        .rst_i   (pif.rst_i),
        .wr_rd_i (pif.wr_rd_i),
        .addr_i  (pif.addr_i),
        .wdata_i (pif.wdata_i),
        .rdata_o (pif.rdata_o),
        .valid_i (pif.valid_i),
        .ready_o (pif.ready_o)
    );

    //--------------------------------------------------------------------------------------------
    //                                  CLOCK GENERATION
    //--------------------------------------------------------------------------------------------

    initial begin
        clk_i = 0;
        forever #5 clk_i = ~clk_i;
    end

    //--------------------------------------------------------------------------------------------
    //                                  RESET AND ENVIRONMENT EXECUTION
    //--------------------------------------------------------------------------------------------

    initial begin

        if (memory_common::verbocity >= HIGH)
            $display("\t--> Inside the TOP_MODULE");

        rst_i = 1;

        reset_task();

        repeat (2) @(posedge clk_i);

        rst_i = 0;

        env = new();

        env.run();

    end

    //--------------------------------------------------------------------------------------------
    //                                  RESET TASK
    //--------------------------------------------------------------------------------------------

    task reset_task();

        pif.wr_rd_i = 0;
        pif.addr_i  = 0;
        pif.wdata_i = 0;
        pif.valid_i = 0;

    endtask

    //--------------------------------------------------------------------------------------------
    //                                  TEST RESULT CHECKING
    //--------------------------------------------------------------------------------------------

    initial begin

        #50;

        wait (2 * (memory_common::gen_count) == memory_common::bfm_count);

        $display("\n***************************************");

        $display("\t--> passing Testcase_name: |%0s|",
                 memory_common::testname);

        $display("\t--> Gen_count:- %0d || BFM_count:- %0d",
                 memory_common::gen_count,
                 memory_common::bfm_count);

        if (memory_common::num_matches == `COUNT &&
            memory_common::num_missmatches == 0)

            $display("\t--> TEST_PASSED: Num_matches:- %0d || num_missmatches:- %0d",
                     memory_common::num_matches,
                     memory_common::num_missmatches);

        else

            $display("\t--> TEST_Failed: Num_matches:- %0d || num_missmatches:- %0d",
                     memory_common::num_matches,
                     memory_common::num_missmatches);

        $finish();

        #10;

    end

endmodule // top

//================================================================================================
//                                  END OF MEMORY TOP MODULE
//================================================================================================
