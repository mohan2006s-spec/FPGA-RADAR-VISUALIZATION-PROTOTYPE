
 
module logic_spec_tb;

    logic reset;
    logic enable;
    logic input_a;
    logic input_b;
    logic output_y;

    logic expected;
    integer i;
    integer errors = 0;

    // Design instantiation
    logic_spec dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        $display("RESET ENABLE A B | Y | EXPECTED");
        $display("--------------------------------");

        // Test all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i;

            expected = (~reset) & enable
                       & input_a & input_b;

            #10;

            if (output_y !== expected) begin
                $display("FAIL: %b %b %b %b | %b | %b",
                    reset, enable, input_a, input_b,
                    output_y, expected);

                errors = errors + 1;
            end
            else begin
                $display("PASS: %b %b %b %b | %b | %b",
                    reset, enable, input_a, input_b,
                    output_y, expected);
            end

        end

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL 16 TESTS PASSED");
        else
            $display("FAILED TESTS = %0d", errors);

        $finish;
    end

endmodule

