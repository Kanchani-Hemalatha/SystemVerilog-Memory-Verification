
//================================================================================================
//                                  MEMORY GENERATOR CLASS DEFINITION
//================================================================================================

class memory_generator;

    //--------------------------------------------------------------------------------------------
    //                                  TRANSACTION OBJECT DECLARATION
    //--------------------------------------------------------------------------------------------

    memory_tx tx, temp;
    memory_tx txQ[$];

    //--------------------------------------------------------------------------------------------
    //                                  GENERATOR RUN TASK
    //--------------------------------------------------------------------------------------------

    task run();

        if (memory_common::verbocity >= HIGH)
            $display("\t--> Inside the Run_task of MEMORY_GENERATOR");

        case (memory_common::testname)

            //------------------------------------------------------------------------------------
            //                                  TEST 1 WRITE
            //------------------------------------------------------------------------------------

            "test_1wr": begin

                tx = new();
                assert(tx.randomize());

                memory_common::gen2bfm.put(tx);
                memory_common::gen_count++;

                if (memory_common::verbocity >= MEDIUM)
                    tx.print("MEMORY_GENERATOR");

            end

            //------------------------------------------------------------------------------------
            //                                  TEST 5 WRITES
            //------------------------------------------------------------------------------------

            "test_5wr": begin

                repeat (5) begin

                    tx = new();
                    assert(tx.randomize());

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

            end

            //------------------------------------------------------------------------------------
            //                                  TEST N WRITES
            //------------------------------------------------------------------------------------

            "test_nwr": begin

                repeat (`COUNT) begin

                    tx = new();
                    assert(tx.randomize());

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

            end

            //------------------------------------------------------------------------------------
            //                                  TEST 1 WRITE AND 1 READ
            //------------------------------------------------------------------------------------

            "test_1wr_1rd": begin

                // Write operation
                tx = new();
                assert(tx.randomize() with { tx.addr == 'hc; });

                memory_common::gen2bfm.put(tx);
                memory_common::gen_count++;

                if (memory_common::verbocity >= MEDIUM)
                    tx.print("MEMORY_GENERATOR");

                // Read operation from the same address
                tx = new();
                assert(tx.randomize() with {
                    tx.wr_rd == 0;
                    tx.addr  == 'hc;
                });

                memory_common::gen2bfm.put(tx);
                memory_common::gen_count++;

                if (memory_common::verbocity >= MEDIUM)
                    tx.print("MEMORY_GENERATOR");

            end

            //------------------------------------------------------------------------------------
            //                                  TEST 5 WRITES AND 5 READS
            //------------------------------------------------------------------------------------

            "test_5wr_5rd": begin

                // Generate and store five write transactions
                repeat (5) begin

                    tx = new();
                    assert(tx.randomize());

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    temp = new tx;
                    txQ.push_back(temp);

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

                // Generate five read transactions from stored addresses
                repeat (5) begin

                    tx = new();
                    temp = txQ.pop_front();

                    assert(tx.randomize() with {
                        tx.wr_rd == 0;
                        tx.addr  == temp.addr;
                    });

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

            end

            //------------------------------------------------------------------------------------
            //                                  TEST N WRITES AND N READS
            //------------------------------------------------------------------------------------

            "test_nwr_nrd": begin

                // Generate and store COUNT write transactions
                repeat (`COUNT) begin

                    tx = new();
                    assert(tx.randomize());

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    temp = new tx;
                    txQ.push_back(temp);

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

                // Generate corresponding read transactions
                repeat (`COUNT) begin

                    tx = new();
                    temp = txQ.pop_front();

                    assert(tx.randomize() with {
                        tx.wr_rd == 0;
                        tx.addr  == temp.addr;
                        tx.wdata == 0;
                    });

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

            end

            //------------------------------------------------------------------------------------
            //                                  TEST UNIQUE ADDRESS LOCATION
            //------------------------------------------------------------------------------------

            "test_unq_addr_loc": begin

                tx = new();

                // Generate COUNT write transactions with cyclic addresses
                repeat (`COUNT) begin

                    assert(tx.randomize());

                    temp = new tx;

                    memory_common::gen2bfm.put(temp);
                    memory_common::gen_count++;

                    txQ.push_back(temp);

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

                // Read data from the corresponding addresses
                repeat (`COUNT) begin

                    tx = new();
                    temp = txQ.pop_front();

                    assert(tx.randomize() with {
                        tx.wr_rd == 0;
                        tx.addr  == temp.addr;
                        tx.wdata == 0;
                    });

                    memory_common::gen2bfm.put(tx);
                    memory_common::gen_count++;

                    if (memory_common::verbocity >= MEDIUM)
                        tx.print("MEMORY_GENERATOR");

                end

            end

        endcase

    endtask

endclass // memory_generator

//================================================================================================
//                                  END OF MEMORY GENERATOR CLASS
//================================================================================================
