
//Testbench for Digital Controller

module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    integer errors;
    reg expected;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        errors = 0;

        $dumpfile("controller.vcd");
        $dumpvars(0, digital_controller_tb);

        $display("Starting controller verification");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i;

            #10;

            expected = (~reset) & enable & input_a & input_b;

            if (output_y !== expected) begin
                $display("FAIL: reset=%b enable=%b A=%b B=%b",
                         reset, enable, input_a, input_b);
                errors = errors + 1;
            end
            else begin
                $display("PASS: reset=%b enable=%b A=%b B=%b Y=%b",
                         reset, enable, input_a, input_b, output_y);
            end

        end

        if (errors == 0)
            $display("ALL 16 TESTS PASSED");
        else
            $display("FAILED TESTS = %0d", errors);

        $finish;

    end

endmodule
