`timescale 1ns/1ps
module tb_digital_controller;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire y;

    integer total_tests;
    integer passed_tests;
    integer failed_tests;

    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    task run_test;
        input [31:0] test_id;
        input r, e, a, b, expected;

        begin
            reset   = r;
            enable  = e;
            input_a = a;
            input_b = b;

            #1;

            total_tests = total_tests + 1;

            if (y === expected) begin
                passed_tests = passed_tests + 1;

                $display("%-4s |  %b     %b     %b  %b  |    %b     |    %b    | PASS",
                    test_id, reset, enable, input_a, input_b, expected, y);
            end
            else begin
                failed_tests = failed_tests + 1;

                $display("%-4s |  %b     %b     %b  %b  |    %b     |    %b    | FAIL",
                    test_id, reset, enable, input_a, input_b, expected, y);
            end

            #9;
        end
    endtask

    initial begin

        $dumpfile("task04_waveform.vcd");
        $dumpvars(0, tb_digital_controller);

        total_tests  = 0;
        passed_tests = 0;
        failed_tests = 0;

        $display("");
        $display("       TASK 04 - SIMULATION RESULTS");
        $display("");
        $display("ID   | RESET ENABLE A B | EXPECTED | OBSERVED | RESULT");
        $display("------------------------------------------------------");

        // Original 16 practice-data records

        run_test("T01",0,0,0,0,0);
        run_test("T02",0,0,0,1,0);
        run_test("T03",0,0,1,0,0);
        run_test("T04",0,0,1,1,0);

        run_test("T05",0,1,0,0,0);
        run_test("T06",0,1,0,1,0);
        run_test("T07",0,1,1,0,0);
        run_test("T08",0,1,1,1,1);

        run_test("T09",1,0,0,0,0);
        run_test("T10",1,0,0,1,0);
        run_test("T11",1,0,1,0,0);
        run_test("T12",1,0,1,1,0);

        run_test("T13",1,1,0,0,0);
        run_test("T14",1,1,0,1,0);
        run_test("T15",1,1,1,0,0);
        run_test("T16",1,1,1,1,0);

        // Additional validation cases

        run_test("V01",0,1,1'bx,1,1'bx);
        run_test("V02",0,1,1'bz,1,1'bx);

        // Simulation summary

        $display("------------------------------------------------------");
        $display("");
        $display("             SIMULATION SUMMARY");
        $display("--------------------------------");
        $display("Total Tests  : %0d", total_tests);
        $display("Passed Tests : %0d", passed_tests);
        $display("Failed Tests : %0d", failed_tests);
        $display("--------------------------------");

        if (failed_tests == 0)
            $display("FINAL STATUS : ALL TESTS PASSED");
        else
            $display("FINAL STATUS : TESTS FAILED");

      $display("----------------------------------------");

        $finish;
    end
endmodule
