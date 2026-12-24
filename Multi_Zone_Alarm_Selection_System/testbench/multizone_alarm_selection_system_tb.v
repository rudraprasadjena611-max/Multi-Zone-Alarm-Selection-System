// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module alarm_system_tb;

    // Inputs
    reg alarm_in;
    reg switch1;
    reg switch2;

    // Outputs
    wire led1, led2, led3, led4;
    wire led1_en, led2_en, led3_en, led4_en;
    wire buzzer, buzzer_en;

    // Instantiate the design
    alarm_system uut (
        .alarm_in(alarm_in),
        .switch1(switch1),
        .switch2(switch2),
        .led1(led1),
        .led2(led2),
        .led3(led3),
        .led4(led4),
        .led1_en(led1_en),
        .led2_en(led2_en),
        .led3_en(led3_en),
        .led4_en(led4_en),
        .buzzer(buzzer),
        .buzzer_en(buzzer_en)
    );

    // Test cases
    initial begin

        $monitor("Time=%0t | Alarm=%b | S1=%b | S2=%b | LED1=%b | LED2=%b | LED3=%b | LED4=%b | Buzzer=%b",
                 $time, alarm_in, switch1, switch2,
                 led1, led2, led3, led4, buzzer);

        // Test 1
        alarm_in = 0; switch1 = 0; switch2 = 0;
        #10;

        // Test 2
        alarm_in = 0; switch1 = 0; switch2 = 1;
        #10;

        // Test 3
        alarm_in = 0; switch1 = 1; switch2 = 0;
        #10;

        // Test 4
        alarm_in = 0; switch1 = 1; switch2 = 1;
        #10;

        // Test 5
        alarm_in = 1; switch1 = 1; switch2 = 1;
        #10;

        // Test 6
        alarm_in = 1; switch1 = 1; switch2 = 0;
        #10;

        // Test 7
        alarm_in = 1; switch1 = 0; switch2 = 1;
        #10;

        // Test 8
        alarm_in = 1; switch1 = 0; switch2 = 0;
        #10;

        $finish;

    end

endmodule