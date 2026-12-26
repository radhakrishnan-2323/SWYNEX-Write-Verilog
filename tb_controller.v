`timescale 1ns/1ns
module tb_controller;
    reg reset, enable, input_a, input_b;
    wire out;
    integer fd, n, r, e, a, b, x, pass, total;
    reg [8*128-1:0] header;
    reg [8*3-1:0] id;

    controller dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .out(out));

    // Drive one set of inputs and wait for the output to settle
    task apply(input ri, input ei, input ai, input bi);
        begin reset = ri; enable = ei; input_a = ai; input_b = bi; #10; end
    endtask

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, dut);
        pass = 0; total = 0;
        fd = $fopen("practice-data.csv", "r");
        if (fd == 0) begin $display("ERROR: practice-data.csv not found"); $finish; end
        n = $fgets(header, fd);
        while ($fscanf(fd, "%3s,%d,%d,%d,%d,%d\n", id, r, e, a, b, x) == 6) begin
            apply(r, e, a, b);
            total = total + 1;
            if (out === x[0]) pass = pass + 1;
            $display("%s reset=%b en=%b a=%b b=%b expected=%0d observed=%b %s",
                     id, reset, enable, input_a, input_b, x, out,
                     (out === x[0]) ? "PASS" : "FAIL");
        end
        $display("Result: %0d/%0d passed", pass, total);

        apply(0, 1, 1, 1);
        $display("V-T01 normal: expected=1 observed=%b %s", out, (out===1'b1)?"PASS":"FAIL");
        apply(0, 1, 1'bx, 1);
        $display("V-T02 missing input_a: expected=x observed=%b %s", out, (out===1'bx)?"PASS":"FAIL");
        // Synthetic bad record: claims output 1 while reset is active
        x = 1; apply(1, 1, 1, 1);
        $display("V-T03 bad record: claimed=%0d observed=%b %s", x, out,
                 (out !== x[0] && out === 1'b0)?"PASS (violation detected)":"FAIL");
        $finish;
    end
endmodule
