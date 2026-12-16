// Code your testbench here
// or browse Examples
`timescale 1ns/1ns

module alu_testb;

    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] opcode;

    wire [7:0] result;
    wire carry;
    wire zero;

   
    alu uut (

        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .zero(zero)

    );

    initial begin

      $dumpfile("dump.vcd");
      $dumpvars(1);

      $display("TIME  | OutputCODE | A | B | RESULT | CARRY | ZERO");

        // Addition
        A = 10;
        B = 5;
        opcode = 3'b000;
        #10;

        // Subtraction
        A = 10;
        B = 5;
        opcode = 3'b001;
        #10;

        // AND
        A = 10;
        B = 5;
        opcode = 3'b010;
        #10;

        // OR
        A = 10;
        B = 5;
        opcode = 3'b011;
        #10;

        // XOR
        A = 10;
        B = 5;
        opcode = 3'b100;
        #10;

        // NOT
        A = 10;
        B = 5;
        opcode = 3'b101;
        #10;

        // Increment
        A = 10;
        B = 0;
        opcode = 3'b110;
        #10;

        // Decrement
        A = 10;
        B = 0;
        opcode = 3'b111;
        #10;

        // Carry test
        A = 255;
        B = 1;
        opcode = 3'b000;
        #10;

        // Zero flag test
        A = 10;
        B = 10;
        opcode = 3'b001;
        #10;

        $finish;

    end

    always @(A, B, opcode, result, carry, zero) begin

        #1;

        $display(
            "%0t   |    %b  |   %d  |   %d  |   %d  |   %b  |   %b ",
            $time,
            opcode,
            A,
            B,
            result,
            carry,
            zero
        );

    end

endmodule
