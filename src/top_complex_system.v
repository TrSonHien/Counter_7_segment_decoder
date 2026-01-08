module top_complex_system(
    input clk,
    input rst,
    output [27:0] leds_out // 4 led 7 thanh x 7 segment = 28 chân ra
);

    // --- PHẦN 1: CLOCK DIVIDER (Làm chậm clock để quan sát) ---
    // Tạo ra một tín hiệu "tick" để kích hoạt logic thay đổi trạng thái
    reg [23:0] prescaler;
    wire tick;
    
    always @(posedge clk or posedge rst) begin
        if (rst) prescaler <= 0;
        else prescaler <= prescaler + 1;
    end
    // Lấy bit cao để tạo nhịp (Tick này chậm hơn clk chính)
    assign tick = (prescaler == 24'hFFFFFF);


    // --- PHẦN 2: LOGIC PHỨC TẠP (LFSR - Linear Feedback Shift Register) ---
    // Đây là mạch tạo số ngẫu nhiên giả, logic XOR của nó tạo ra routing rối rắm
    reg [15:0] lfsr_data;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            lfsr_data <= 16'hACE1; // Seed ban đầu khác 0
        end else if (tick) begin
            // Đa thức phản hồi cho 16-bit LFSR: x^16 + x^14 + x^13 + x^11 + 1
            lfsr_data <= {lfsr_data[14:0], 
                          lfsr_data[15] ^ lfsr_data[13] ^ lfsr_data[12] ^ lfsr_data[10]};
        end
    end


    // --- PHẦN 3: ALU ĐƠN GIẢN (Tạo thêm path logic) ---
    // Tính toán thêm một giá trị phụ dựa trên LFSR để hiển thị
    reg [15:0] display_value;
    reg [1:0] mode_counter; // Chuyển chế độ hiển thị sau mỗi chu kỳ

    always @(posedge clk or posedge rst) begin
        if (rst) mode_counter <= 0;
        else if (tick) mode_counter <= mode_counter + 1;
    end

    always @(*) begin
        case (mode_counter)
            2'b00: display_value = lfsr_data;                 // Hiển thị Raw LFSR
            2'b01: display_value = lfsr_data + 16'h1234;      // Phép cộng
            2'b10: display_value = lfsr_data ^ 16'hFFFF;      // Phép đảo bit (XOR)
            2'b11: display_value = {lfsr_data[7:0], lfsr_data[15:8]}; // Swapping
        endcase
    end


    // --- PHẦN 4: GỌI 4 MACRO (MULTI-INSTANTIATION) ---
    // Thử thách: Bạn phải xếp 4 con này lên chip sao cho dây không bị rối!
    
    // Macro 0: Hiển thị 4 bit thấp [3:0] -> Nối vào led_out[6:0]
    seven_seg u_seg0 (
        .num(display_value[3:0]),
        .seg(leds_out[6:0])
    );

    // Macro 1: Hiển thị [7:4] -> Nối vào led_out[13:7]
    seven_seg u_seg1 (
        .num(display_value[7:4]),
        .seg(leds_out[13:7])
    );

    // Macro 2: Hiển thị [11:8] -> Nối vào led_out[20:14]
    seven_seg u_seg2 (
        .num(display_value[11:8]),
        .seg(leds_out[20:14])
    );

    // Macro 3: Hiển thị [15:12] -> Nối vào led_out[27:21]
    seven_seg u_seg3 (
        .num(display_value[15:12]),
        .seg(leds_out[27:21])
    );

endmodule
