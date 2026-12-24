(*top*)
module alarm_system(
    (* iopad_external_pin *)input wire alarm_in,
    (* iopad_external_pin *)input wire switch1,
    (* iopad_external_pin *)input wire switch2,
    (* iopad_external_pin *)output wire led1,
    (* iopad_external_pin *)output wire led2,
    (* iopad_external_pin *)output wire led3,
    (* iopad_external_pin *)output wire led4,
    (* iopad_external_pin *)output wire led1_en,
    (* iopad_external_pin *)output wire led2_en,
    (* iopad_external_pin *)output wire led3_en,
    (* iopad_external_pin *)output wire led4_en,
    (* iopad_external_pin *)output wire buzzer,
    (* iopad_external_pin *)output wire buzzer_en
);
    // 1:4 Demultiplexer (00 -> led1, 01 -> led2, 10 -> led3, 11 -> led4)
    assign led1 = ~alarm_in & switch1 & switch2;
    assign led2 = switch1 & ~switch2;
    assign led3 = ~switch1 & switch2;
    assign led4 = ~switch1 & ~switch2;

    // Buzzer (OFF when led1 is active at 00, ON for led2, led3, or led4)
    assign buzzer = led1|led2 | led3 | led4;

    // Enable signals
    assign led1_en = 1'b1;
    assign led2_en = 1'b1;
    assign led3_en = 1'b1;
    assign led4_en = 1'b1;
    assign buzzer_en = 1'b1;
endmodule