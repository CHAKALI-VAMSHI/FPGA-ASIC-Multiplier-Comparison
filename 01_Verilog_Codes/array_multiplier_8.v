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
    input [7:0]x,y,
    input clk,rst,
    output reg [15:0]mul_out
);

reg [7:0]x_reg,y_reg;

always @(posedge clk) begin
    if(rst) begin
        x_reg <= 8'd0;
        y_reg <= 8'd0;
    end
    else begin
        x_reg <= x;
        y_reg <= y;
    end
end

wire [15:0]z;
assign z[0] = x_reg[0]&y_reg[0];

wire w0,w1,w2,w3,w4,w5,w6,w7;
assign w0 = x_reg[0]&y_reg[0];
assign w1 = x_reg[1]&y_reg[0];
assign w2 = x_reg[2]&y_reg[0];
assign w3 = x_reg[3]&y_reg[0];
assign w4 = x_reg[4]&y_reg[0];
assign w5 = x_reg[5]&y_reg[0];
assign w6 = x_reg[6]&y_reg[0];
assign w7 = x_reg[7]&y_reg[0];

wire w8,w9,w10,w11,w12,w13,w14,w15;
assign w8 = x_reg[0]&y_reg[1];
assign w9 = x_reg[1]&y_reg[1];
assign w10 = x_reg[2]&y_reg[1];
assign w11 = x_reg[3]&y_reg[1];
assign w12 = x_reg[4]&y_reg[1];
assign w13 = x_reg[5]&y_reg[1];
assign w14 = x_reg[6]&y_reg[1];
assign w15 = x_reg[7]&y_reg[1];

wire w16,w17,w18,w19,w20,w21,w22,w23;
assign w16 = x_reg[0]&y_reg[2];
assign w17 = x_reg[1]&y_reg[2];
assign w18 = x_reg[2]&y_reg[2];
assign w19 = x_reg[3]&y_reg[2];
assign w20 = x_reg[4]&y_reg[2];
assign w21 = x_reg[5]&y_reg[2];
assign w22 = x_reg[6]&y_reg[2];
assign w23 = x_reg[7]&y_reg[2];

wire w24,w25,w26,w27,w28,w29,w30,w31;
assign w24 = x_reg[0]&y_reg[3];
assign w25 = x_reg[1]&y_reg[3];
assign w26 = x_reg[2]&y_reg[3];
assign w27 = x_reg[3]&y_reg[3];
assign w28 = x_reg[4]&y_reg[3];
assign w29 = x_reg[5]&y_reg[3];
assign w30 = x_reg[6]&y_reg[3];
assign w31 = x_reg[7]&y_reg[3];

wire w32,w33,w34,w35,w36,w37,w38,w39;
assign w32 = x_reg[0]&y_reg[4];
assign w33 = x_reg[1]&y_reg[4];
assign w34 = x_reg[2]&y_reg[4];
assign w35 = x_reg[3]&y_reg[4];
assign w36 = x_reg[4]&y_reg[4];
assign w37 = x_reg[5]&y_reg[4];
assign w38 = x_reg[6]&y_reg[4];
assign w39 = x_reg[7]&y_reg[4];

wire w40,w41,w42,w43,w44,w45,w46,w47;
assign w40 = x_reg[0]&y_reg[5];
assign w41 = x_reg[1]&y_reg[5];
assign w42 = x_reg[2]&y_reg[5];
assign w43 = x_reg[3]&y_reg[5];
assign w44 = x_reg[4]&y_reg[5];
assign w45 = x_reg[5]&y_reg[5];
assign w46 = x_reg[6]&y_reg[5];
assign w47 = x_reg[7]&y_reg[5];

wire w48,w49,w50,w51,w52,w53,w54,w55;
assign w48 = x_reg[0]&y_reg[6];
assign w49 = x_reg[1]&y_reg[6];
assign w50 = x_reg[2]&y_reg[6];
assign w51 = x_reg[3]&y_reg[6];
assign w52 = x_reg[4]&y_reg[6];
assign w53 = x_reg[5]&y_reg[6];
assign w54 = x_reg[6]&y_reg[6];
assign w55 = x_reg[7]&y_reg[6];

wire w56,w57,w58,w59,w60,w61,w62,w63;
assign w56 = x_reg[0]&y_reg[7];
assign w57 = x_reg[1]&y_reg[7];
assign w58 = x_reg[2]&y_reg[7];
assign w59 = x_reg[3]&y_reg[7];
assign w60 = x_reg[4]&y_reg[7];
assign w61 = x_reg[5]&y_reg[7];
assign w62 = x_reg[6]&y_reg[7];
assign w63 = x_reg[7]&y_reg[7];

wire c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,
     c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,
     c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,c40,c41,c42,c43,
     c44,c45,c46,c47,c48,c49,c50,c51,c52,c53,c54;

wire s0,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12,s13,
     s14,s15,s16,s17,s18,s19,s20,s21,s22,s23,s24,s25,
     s26,s27,s28,s29,s30,s31,s32,s33,s34,s35,s36,s37,
     s38,s39,s40,s41,s42,s43,s44,s45,s46,s47,s48,s49;

// level 1
half_adder h0(.p(w1),.q(w8),.sum(z[1]),.cout(c0));
full_adder f0(.a(w2),.b(w9),.c(c0),.sum(s0),.cout(c1));
full_adder f1(.a(w3),.b(w10),.c(c1),.sum(s1),.cout(c2));
full_adder f2(.a(w4),.b(w11),.c(c2),.sum(s2),.cout(c3));
full_adder f3(.a(w5),.b(w12),.c(c3),.sum(s3),.cout(c4));
full_adder f4(.a(w6),.b(w13),.c(c4),.sum(s4),.cout(c5));
full_adder f5(.a(w7),.b(w14),.c(c5),.sum(s5),.cout(c6));
half_adder h1(.p(w15),.q(c6),.sum(s6),.cout(c7));

// level 2
half_adder h2(.p(w16),.q(s0),.sum(z[2]),.cout(c8));
full_adder f6(.a(w17),.b(s1),.c(c8),.sum(s7),.cout(c9));
full_adder f7(.a(w18),.b(s2),.c(c9),.sum(s8),.cout(c10));
full_adder f8(.a(w19),.b(s3),.c(c10),.sum(s9),.cout(c11));
full_adder f9(.a(w20),.b(s4),.c(c11),.sum(s10),.cout(c12));
full_adder f10(.a(w21),.b(s5),.c(c12),.sum(s11),.cout(c13));
full_adder f11(.a(w22),.b(s6),.c(c13),.sum(s12),.cout(c14));
full_adder f12(.a(w23),.b(c7),.c(c14),.sum(s13),.cout(c15));

// level 3
half_adder h3(.p(w24),.q(s7),.sum(z[3]),.cout(c16));
full_adder f13(.a(w25),.b(s8),.c(c16),.sum(s14),.cout(c17));
full_adder f14(.a(w26),.b(s9),.c(c17),.sum(s15),.cout(c18));
full_adder f15(.a(w27),.b(s10),.c(c18),.sum(s16),.cout(c19));
full_adder f16(.a(w28),.b(s11),.c(c19),.sum(s17),.cout(c20));
full_adder f17(.a(w29),.b(s12),.c(c20),.sum(s18),.cout(c21));
full_adder f18(.a(w30),.b(s13),.c(c21),.sum(s19),.cout(c22));
full_adder f19(.a(w31),.b(c15),.c(c22),.sum(s20),.cout(c23));


// level 4
half_adder h4(.p(w32),.q(s14),.sum(z[4]),.cout(c24));
full_adder f20(.a(w33),.b(s15),.c(c24),.sum(s21),.cout(c25));
full_adder f21(.a(w34),.b(s16),.c(c25),.sum(s22),.cout(c26));
full_adder f22(.a(w35),.b(s17),.c(c26),.sum(s23),.cout(c27));
full_adder f23(.a(w36),.b(s18),.c(c27),.sum(s24),.cout(c28));
full_adder f24(.a(w37),.b(s19),.c(c28),.sum(s25),.cout(c29));
full_adder f25(.a(w38),.b(s20),.c(c29),.sum(s26),.cout(c30));
full_adder f26(.a(w39),.b(c23),.c(c30),.sum(s27),.cout(c31));

// level 5
half_adder h5(.p(w40),.q(s21),.sum(z[5]),.cout(c32));
full_adder f27(.a(w41),.b(s22),.c(c32),.sum(s28),.cout(c33));
full_adder f28(.a(w42),.b(s23),.c(c33),.sum(s29),.cout(c34));
full_adder f29(.a(w43),.b(s24),.c(c34),.sum(s30),.cout(c35));
full_adder f30(.a(w44),.b(s25),.c(c35),.sum(s31),.cout(c36));
full_adder f31(.a(w45),.b(s26),.c(c36),.sum(s32),.cout(c37));
full_adder f32(.a(w46),.b(s27),.c(c37),.sum(s33),.cout(c38));
full_adder f33(.a(w47),.b(c31),.c(c38),.sum(s34),.cout(c39));

// level 6
half_adder h6(.p(w48),.q(s28),.sum(z[6]),.cout(c40));
full_adder f34(.a(w49),.b(s29),.c(c40),.sum(s35),.cout(c41));
full_adder f35(.a(w50),.b(s30),.c(c41),.sum(s36),.cout(c42));
full_adder f36(.a(w51),.b(s31),.c(c42),.sum(s37),.cout(c43));
full_adder f37(.a(w52),.b(s32),.c(c43),.sum(s38),.cout(c44));
full_adder f38(.a(w53),.b(s33),.c(c44),.sum(s39),.cout(c45));
full_adder f39(.a(w54),.b(s34),.c(c45),.sum(s40),.cout(c46));
full_adder f40(.a(w55),.b(c39),.c(c46),.sum(s41),.cout(c47));

// level 7
half_adder h7(.p(w56),.q(s35),.sum(z[7]),.cout(c48));
full_adder f41(.a(w57),.b(s36),.c(c48),.sum(z[8]),.cout(c49));
full_adder f42(.a(w58),.b(s37),.c(c49),.sum(z[9]),.cout(c50));
full_adder f43(.a(w59),.b(s38),.c(c50),.sum(z[10]),.cout(c51));
full_adder f44(.a(w60),.b(s39),.c(c51),.sum(z[11]),.cout(c52));
full_adder f45(.a(w61),.b(s40),.c(c52),.sum(z[12]),.cout(c53));
full_adder f46(.a(w62),.b(s41),.c(c53),.sum(z[13]),.cout(c54));
full_adder f47(.a(w63),.b(c47),.c(c54),.sum(z[14]),.cout(z[15]));

always @(posedge clk) begin
    if(rst)
        mul_out <= 16'd0;
    else
        mul_out <= z;
end




endmodule