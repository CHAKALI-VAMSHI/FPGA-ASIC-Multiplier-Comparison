module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
assign sum = (a^b^cin);
assign cout = ((a&b) | (b&cin) | (cin&a));
endmodule

module half_adder(
    input x,
    input y,
    output sum_1,
    output cout_1
);
assign sum_1 = x^y;
assign cout_1 = x&y;
endmodule


module wallece_tree_multiplier(
     input [7:0]a,b,
     input clk,rst,
     output [15:0]mul_out,
     output reg [15:0]z
);

reg [7:0]a_reg,b_reg;
always @(posedge clk) begin
    if(rst) begin
        a_reg <= 8'd0;
        b_reg <= 8'd0;
    end
    else begin
        a_reg <= a;
        b_reg <= b;
    end
end

wire [7:0]pp0,pp1,pp2,pp3,pp4,pp5,pp6,pp7;

assign pp0[0] = a_reg[0]&b_reg[0];
assign pp0[1] = a_reg[1]&b_reg[0];
assign pp0[2] = a_reg[2]&b_reg[0];
assign pp0[3] = a_reg[3]&b_reg[0];
assign pp0[4] = a_reg[4]&b_reg[0];
assign pp0[5] = a_reg[5]&b_reg[0];
assign pp0[6] = a_reg[6]&b_reg[0];
assign pp0[7] = a_reg[7]&b_reg[0];

assign pp1[0] = a_reg[0]&b_reg[1];
assign pp1[1] = a_reg[1]&b_reg[1];
assign pp1[2] = a_reg[2]&b_reg[1];
assign pp1[3] = a_reg[3]&b_reg[1];
assign pp1[4] = a_reg[4]&b_reg[1];
assign pp1[5] = a_reg[5]&b_reg[1];
assign pp1[6] = a_reg[6]&b_reg[1];
assign pp1[7] = a_reg[7]&b_reg[1];

assign pp2[0] = a_reg[0]&b_reg[2];
assign pp2[1] = a_reg[1]&b_reg[2];
assign pp2[2] = a_reg[2]&b_reg[2];
assign pp2[3] = a_reg[3]&b_reg[2];
assign pp2[4] = a_reg[4]&b_reg[2];
assign pp2[5] = a_reg[5]&b_reg[2];
assign pp2[6] = a_reg[6]&b_reg[2];
assign pp2[7] = a_reg[7]&b_reg[2];

assign pp3[0] = a_reg[0]&b_reg[3];
assign pp3[1] = a_reg[1]&b_reg[3];
assign pp3[2] = a_reg[2]&b_reg[3];
assign pp3[3] = a_reg[3]&b_reg[3];
assign pp3[4] = a_reg[4]&b_reg[3];
assign pp3[5] = a_reg[5]&b_reg[3];
assign pp3[6] = a_reg[6]&b_reg[3];
assign pp3[7] = a_reg[7]&b_reg[3];

assign pp4[0] = a_reg[0]&b_reg[4];
assign pp4[1] = a_reg[1]&b_reg[4];
assign pp4[2] = a_reg[2]&b_reg[4];
assign pp4[3] = a_reg[3]&b_reg[4];
assign pp4[4] = a_reg[4]&b_reg[4];
assign pp4[5] = a_reg[5]&b_reg[4];
assign pp4[6] = a_reg[6]&b_reg[4];
assign pp4[7] = a_reg[7]&b_reg[4];

assign pp5[0] = a_reg[0]&b_reg[5];
assign pp5[1] = a_reg[1]&b_reg[5];
assign pp5[2] = a_reg[2]&b_reg[5];
assign pp5[3] = a_reg[3]&b_reg[5];
assign pp5[4] = a_reg[4]&b_reg[5];
assign pp5[5] = a_reg[5]&b_reg[5];
assign pp5[6] = a_reg[6]&b_reg[5];
assign pp5[7] = a_reg[7]&b_reg[5];

assign pp6[0] = a_reg[0]&b_reg[6];
assign pp6[1] = a_reg[1]&b_reg[6];
assign pp6[2] = a_reg[2]&b_reg[6];
assign pp6[3] = a_reg[3]&b_reg[6];
assign pp6[4] = a_reg[4]&b_reg[6];
assign pp6[5] = a_reg[5]&b_reg[6];
assign pp6[6] = a_reg[6]&b_reg[6];
assign pp6[7] = a_reg[7]&b_reg[6];

assign pp7[0] = a_reg[0]&b_reg[7];
assign pp7[1] = a_reg[1]&b_reg[7];
assign pp7[2] = a_reg[2]&b_reg[7];
assign pp7[3] = a_reg[3]&b_reg[7];
assign pp7[4] = a_reg[4]&b_reg[7];
assign pp7[5] = a_reg[5]&b_reg[7];
assign pp7[6] = a_reg[6]&b_reg[7];
assign pp7[7] = a_reg[7]&b_reg[7];

wire [9:0]s0;
wire [7:0]c0;

assign s0[0] = pp0[0];
half_adder h1(pp0[1],pp1[0],s0[1],c0[0]);
full_adder f1(pp0[2],pp1[1],pp2[0],s0[2],c0[1]);
full_adder f2(pp0[3],pp1[2],pp2[1],s0[3],c0[2]);
full_adder f3(pp0[4],pp1[3],pp2[2],s0[4],c0[3]);
full_adder f4(pp0[5],pp1[4],pp2[3],s0[5],c0[4]);
full_adder f5(pp0[6],pp1[5],pp2[4],s0[6],c0[5]);
full_adder f6(pp0[7],pp1[6],pp2[5],s0[7],c0[6]);
half_adder h2(pp1[7],pp2[6],s0[8],c0[7]);
assign s0[9] = pp2[7];

wire [9:0]s1;
wire [7:0]c1;

assign s1[0] = pp3[0];
half_adder h3(pp3[1],pp4[0],s1[1],c1[0]);
full_adder f7(pp3[2],pp4[1],pp5[0],s1[2],c1[1]);
full_adder f8(pp3[3],pp4[2],pp5[1],s1[3],c1[2]);
full_adder f9(pp3[4],pp4[3],pp5[2],s1[4],c1[3]);
full_adder f10(pp3[5],pp4[4],pp5[3],s1[5],c1[4]);
full_adder f11(pp3[6],pp4[5],pp5[4],s1[6],c1[5]);
full_adder f12(pp3[7],pp4[6],pp5[5],s1[7],c1[6]);
half_adder h4(pp4[7],pp5[6],s1[8],c1[7]);
assign s1[9] = pp5[7];

wire [12:0]s2;
wire [7:0]c2;

assign s2[0] = s0[0];
assign s2[1] = s0[1];
half_adder h5(s0[2],c0[0],s2[2],c2[0]);
full_adder f13(s0[3],c0[1],s1[0],s2[3],c2[1]);
full_adder f14(s0[4],c0[2],s1[1],s2[4],c2[2]);
full_adder f15(s0[5],c0[3],s1[2],s2[5],c2[3]);
full_adder f16(s0[6],c0[4],s1[3],s2[6],c2[4]);
full_adder f17(s0[7],c0[5],s1[4],s2[7],c2[5]);
full_adder f18(s0[8],c0[6],s1[5],s2[8],c2[6]);
full_adder f19(s0[9],c0[7],s1[6],s2[9],c2[7]);
assign s2[10] = s1[7];
assign s2[11] = s1[8];
assign s2[12] = s1[9];

wire [9:0]s3;
wire [7:0]c3;

assign s3[0] = c1[0];
half_adder h6(c1[1],pp6[0],s3[1],c3[0]);
full_adder f20(c1[2],pp6[1],pp7[0],s3[2],c3[1]);
full_adder f21(c1[3],pp6[2],pp7[1],s3[3],c3[2]);
full_adder f22(c1[4],pp6[3],pp7[2],s3[4],c3[3]);
full_adder f23(c1[5],pp6[4],pp7[3],s3[5],c3[4]);
full_adder f24(c1[6],pp6[5],pp7[4],s3[6],c3[5]);
full_adder f25(c1[7],pp6[6],pp7[5],s3[7],c3[6]);
half_adder h7(pp6[7],pp7[6],s3[8],c3[7]);
assign s3[9] = pp7[7];

wire [14:0]s4;
wire [9:0]c4;

assign s4[0] = s2[0];
assign s4[1] = s2[1];
assign s4[2] = s2[2];
half_adder h8(s2[3],c2[0],s4[3],c4[0]);
half_adder h9(s2[4],c2[1],s4[4],c4[1]);
full_adder f26(s2[5],s3[0],c2[2],s4[5],c4[2]);
full_adder f27(s2[6],s3[1],c2[3],s4[6],c4[3]);
full_adder f28(s2[7],s3[2],c2[4],s4[7],c4[4]);
full_adder f29(s2[8],s3[3],c2[5],s4[8],c4[5]);
full_adder f30(s2[9],s3[4],c2[6],s4[9],c4[6]);
full_adder f31(s2[10],s3[5],c2[7],s4[10],c4[7]);
half_adder h10(s2[11],s3[6],s4[11],c4[8]);
half_adder h11(s2[12],s3[7],s4[12],c4[9]);
assign s4[13] = s3[8];
assign s4[14] = s3[9];

wire [14:0]s5;
wire [10:0]c5;

assign s5[0] = s4[0];
assign s5[1] = s4[1];
assign s5[2] = s4[2];
assign s5[3] = s4[3];
half_adder h12(s4[4],c4[0],s5[4],c5[0]);
half_adder h13(s4[5],c4[1],s5[5],c5[1]);
half_adder h14(s4[6],c4[2],s5[6],c5[2]);
full_adder f32(s4[7],c3[0],c4[3],s5[7],c5[3]);
full_adder f33(s4[8],c3[1],c4[4],s5[8],c5[4]);
full_adder f34(s4[9],c3[2],c4[5],s5[9],c5[5]);
full_adder f35(s4[10],c3[3],c4[6],s5[10],c5[6]);
full_adder f36(s4[11],c3[4],c4[7],s5[11],c5[7]);
full_adder f37(s4[12],c3[5],c4[8],s5[12],c5[8]);
full_adder f38(s4[13],c3[6],c4[9],s5[13],c5[9]);
half_adder h15(s4[14],c3[7],s5[14],c5[10]);

//RCA

wire [10:0]c;
assign mul_out[0] = s5[0];
assign mul_out[1] = s5[1];
assign mul_out[2] = s5[2];
assign mul_out[3] = s5[3];
assign mul_out[4] = s5[4];

half_adder h16(.x(s5[5]),.y(c5[0]),.sum_1(mul_out[5]),.cout_1(c[0]));
full_adder f39(.a(s5[6]),.b(c5[1]),.cin(c[0]),.sum(mul_out[6]),.cout(c[1]));
full_adder f40(.a(s5[7]),.b(c5[2]),.cin(c[1]),.sum(mul_out[7]),.cout(c[2]));
full_adder f41(.a(s5[8]),.b(c5[3]),.cin(c[2]),.sum(mul_out[8]),.cout(c[3]));
full_adder f42(.a(s5[9]),.b(c5[4]),.cin(c[3]),.sum(mul_out[9]),.cout(c[4]));
full_adder f43(.a(s5[10]),.b(c5[5]),.cin(c[4]),.sum(mul_out[10]),.cout(c[5]));
full_adder f44(.a(s5[11]),.b(c5[6]),.cin(c[5]),.sum(mul_out[11]),.cout(c[6]));
full_adder f45(.a(s5[12]),.b(c5[7]),.cin(c[6]),.sum(mul_out[12]),.cout(c[7]));
full_adder f46(.a(s5[13]),.b(c5[8]),.cin(c[7]),.sum(mul_out[13]),.cout(c[8]));
full_adder f47(.a(s5[14]),.b(c5[9]),.cin(c[8]),.sum(mul_out[14]),.cout(c[9]));
half_adder h17(.x(1'b0),.y(c5[10]),.sum_1(mul_out[15]),.cout_1(c[10]));

always @(posedge clk) begin
    if(rst)
        z <= 16'd0;
    else
        z <= mul_out;
end

endmodule