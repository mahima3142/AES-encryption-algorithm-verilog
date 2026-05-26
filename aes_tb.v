`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.03.2026 21:17:18
// Design Name: 
// Module Name: aes_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module aes_tb;

reg [127:0] plaintext;
reg [127:0] key;
wire [127:0] ciphertext;

// Instantiate DUT
aes_encrypt uut (
    .plaintext(plaintext),
    .key(key),
    .ciphertext(ciphertext)
);

initial begin
    // Test values
    plaintext = 128'h00112233445566778899AABBCCDDEEFF;
    key       = 128'h000102030405060708090A0B0C0D0E0F;

    #10;

    $display("Plaintext  = %h", plaintext);
    $display("Key        = %h", key);
    $display("Ciphertext = %h", ciphertext);

    #10;
    $finish;
end

endmodule
