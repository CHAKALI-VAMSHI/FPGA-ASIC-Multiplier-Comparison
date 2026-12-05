module full_adder(
    input a,b,c,
    output sum,cout
);
    assign sum = (a^b^c);
    assign cout = ((a&b)| (b&c) | (c&a));
endmodule

module half_adder(
    input p,q,
    output sum,cout
);
    assign sum = (p^q);
    assign cout = (p&q);
endmodule

module array_multiplier(
    input [3:0]x,y,
    input clk,rst,
    output reg [7:0]mul_out
);

reg [3:0]x_reg,y_reg;
always @(posedge clk) begin
    if(rst) begin
    x_reg <= 4'd0;
    y_reg <= 4'd0;
    end
    else begin
    x_reg <= x;
    y_reg <= y;
    end
end

wire [7:0]z;
assign z[0] = x_reg[0]&y_reg[0];

wire w1,w2,w3;

assign w1 = x_reg[1]&y_reg[0];
assign w2 = x_reg[2]&y_reg[0];
assign w3 = x_reg[3]&y_reg[0];

wire w4,w5,w6,w7;
assign w4 = x_reg[0]&y_reg[1];
assign w5 = x_reg[1]&y_reg[1];
assign w6 = x_reg[2]&y_reg[1];
assign w7 = x_reg[3]&y_reg[1];

wire w8,w9,w10,w11;
assign w8 = x_reg[0]&y_reg[2];
assign w9 = x_reg[1]&y_reg[2];
assign w10 = x_reg[2]&y_reg[2];
assign w11 = x_reg[3]&y_reg[2];

wire w12,w13,w14,w15;
assign w12 = x_reg[0]&y_reg[3];
assign w13 = x_reg[1]&y_reg[3];
assign w14 = x_reg[2]&y_reg[3];
assign w15 = x_reg[3]&y_reg[3];

wire c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10;
wire s0,s1,s2,s3,s4,s5;

// level 1
half_adder h0(.p(w1),.q(w4),.sum(z[1]),.cout(c0));
full_adder f0(.a(w2),.b(w5),.c(c0),.sum(s0),.cout(c1));
full_adder f1(.a(w3),.b(w6),.c(c1),.sum(s1),.cout(c2));
half_adder h1(.p(w7),.q(c2),.sum(s2),.cout(c3));
// level 2
half_adder h2(.p(w8),.q(s0),.sum(z[2]),.cout(c4));
full_adder f2(.a(w9),.b(s1),.c(c4),.sum(s3),.cout(c5));
full_adder f3(.a(w10),.b(s2),.c(c5),.sum(s4),.cout(c6));
full_adder f4(.a(w11),.b(c3),.c(c6),.sum(s5),.cout(c7));
//level 3
half_adder h3(.p(w12),.q(s3),.sum(z[3]),.cout(c8));
full_adder f5(.a(w13),.b(c8),.c(s4),.sum(z[4]),.cout(c9));
full_adder f6(.a(w14),.b(c9),.c(s5),.sum(z[5]),.cout(c10));
full_adder f7(.a(w15),.b(c7),.c(c10),.sum(z[6]),.cout(z[7]));

always @(posedge clk) begin
    if(rst) 
        mul_out <= 8'd0;
    else
        mul_out <= z;
end

endmodule
