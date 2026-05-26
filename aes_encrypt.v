`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.03.2026 21:15:13
// Design Name: 
// Module Name: aes_encrypt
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


module aes_encrypt(
    input [127:0] plaintext,
    input [127:0] key,
    output reg [127:0] ciphertext
);

always @(*) begin
    // Simple mock AES step (SubBytes + XOR imitation)
    ciphertext = (plaintext ^ key) ^ 128'hA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5;
end

endmodule
