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


module white_box(
    input a,b,ci,si,
    output sum,cout
);
full_adder f0(.a(a&b),.b(ci),.cin(si),.sum(sum),.cout(cout));
endmodule


module grey_box(
    input p,q,ci,si,
    output sum,cout
);
full_adder f0(.a(~(p&q)),.b(ci),.cin(si),.sum(sum),.cout(cout));
endmodule

module baugh_wooley(
    input [7:0]x,y,
    input clk,rst,
    output reg [15:0]mul_out,
    output [15:0]z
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

wire [71:0]s;
wire [71:0]c;

// STAGE 1
white_box w0(.a(x_reg[0]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[0]),.cout(c[0]));
white_box w1(.a(x_reg[1]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[1]),.cout(c[1]));
white_box w2(.a(x_reg[2]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[2]),.cout(c[2]));
white_box w3(.a(x_reg[3]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[3]),.cout(c[3]));
white_box w4(.a(x_reg[4]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[4]),.cout(c[4]));
white_box w5(.a(x_reg[5]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[5]),.cout(c[5]));
white_box w6(.a(x_reg[6]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[6]),.cout(c[6]));
grey_box g0(.p(x_reg[7]),.q(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[7]),.cout(c[7]));

// STAGE 2
white_box w7(.a(x_reg[0]),.b(y_reg[1]),.ci(c[0]),.si(s[1]),.sum(s[8]),.cout(c[8]));
white_box w8(.a(x_reg[1]),.b(y_reg[1]),.ci(c[1]),.si(s[2]),.sum(s[9]),.cout(c[9]));
white_box w9(.a(x_reg[2]),.b(y_reg[1]),.ci(c[2]),.si(s[3]),.sum(s[10]),.cout(c[10]));
white_box w10(.a(x_reg[3]),.b(y_reg[1]),.ci(c[3]),.si(s[4]),.sum(s[11]),.cout(c[11]));
white_box w11(.a(x_reg[4]),.b(y_reg[1]),.ci(c[4]),.si(s[5]),.sum(s[12]),.cout(c[12]));
white_box w12(.a(x_reg[5]),.b(y_reg[1]),.ci(c[5]),.si(s[6]),.sum(s[13]),.cout(c[13]));
white_box w13(.a(x_reg[6]),.b(y_reg[1]),.ci(c[6]),.si(s[7]),.sum(s[14]),.cout(c[14]));
grey_box g1(.p(x_reg[7]),.q(y_reg[1]),.ci(c[7]),.si(1'b0),.sum(s[15]),.cout(c[15]));

// STAGE 3
white_box w14(.a(x_reg[0]),.b(y_reg[2]),.ci(c[8]),.si(s[9]),.sum(s[16]),.cout(c[16]));
white_box w15(.a(x_reg[1]),.b(y_reg[2]),.ci(c[9]),.si(s[10]),.sum(s[17]),.cout(c[17]));
white_box w16(.a(x_reg[2]),.b(y_reg[2]),.ci(c[10]),.si(s[11]),.sum(s[18]),.cout(c[18]));
white_box w17(.a(x_reg[3]),.b(y_reg[2]),.ci(c[11]),.si(s[12]),.sum(s[19]),.cout(c[19]));
white_box w18(.a(x_reg[4]),.b(y_reg[2]),.ci(c[12]),.si(s[13]),.sum(s[20]),.cout(c[20]));
white_box w19(.a(x_reg[5]),.b(y_reg[2]),.ci(c[13]),.si(s[14]),.sum(s[21]),.cout(c[21]));
white_box w20(.a(x_reg[6]),.b(y_reg[2]),.ci(c[14]),.si(s[15]),.sum(s[22]),.cout(c[22]));
grey_box g2(.p(x_reg[7]),.q(y_reg[2]),.ci(c[15]),.si(1'b0),.sum(s[23]),.cout(c[23]));

// STAGE 4
white_box w21(.a(x_reg[0]),.b(y_reg[3]),.ci(c[16]),.si(s[17]),.sum(s[24]),.cout(c[24]));
white_box w22(.a(x_reg[1]),.b(y_reg[3]),.ci(c[17]),.si(s[18]),.sum(s[25]),.cout(c[25]));
white_box w23(.a(x_reg[2]),.b(y_reg[3]),.ci(c[18]),.si(s[19]),.sum(s[26]),.cout(c[26]));
white_box w24(.a(x_reg[3]),.b(y_reg[3]),.ci(c[19]),.si(s[20]),.sum(s[27]),.cout(c[27]));
white_box w25(.a(x_reg[4]),.b(y_reg[3]),.ci(c[20]),.si(s[21]),.sum(s[28]),.cout(c[28]));
white_box w26(.a(x_reg[5]),.b(y_reg[3]),.ci(c[21]),.si(s[22]),.sum(s[29]),.cout(c[29]));
white_box w27(.a(x_reg[6]),.b(y_reg[3]),.ci(c[22]),.si(s[23]),.sum(s[30]),.cout(c[30]));
grey_box g3(.p(x_reg[7]),.q(y_reg[3]),.ci(c[23]),.si(1'b0),.sum(s[31]),.cout(c[31]));

// STAGE 5
white_box w28(.a(x_reg[0]),.b(y_reg[4]),.ci(c[24]),.si(s[25]),.sum(s[32]),.cout(c[32]));
white_box w29(.a(x_reg[1]),.b(y_reg[4]),.ci(c[25]),.si(s[26]),.sum(s[33]),.cout(c[33]));
white_box w30(.a(x_reg[2]),.b(y_reg[4]),.ci(c[26]),.si(s[27]),.sum(s[34]),.cout(c[34]));
white_box w31(.a(x_reg[3]),.b(y_reg[4]),.ci(c[27]),.si(s[28]),.sum(s[35]),.cout(c[35]));
white_box w32(.a(x_reg[4]),.b(y_reg[4]),.ci(c[28]),.si(s[29]),.sum(s[36]),.cout(c[36]));
white_box w33(.a(x_reg[5]),.b(y_reg[4]),.ci(c[29]),.si(s[30]),.sum(s[37]),.cout(c[37]));
white_box w34(.a(x_reg[6]),.b(y_reg[4]),.ci(c[30]),.si(s[31]),.sum(s[38]),.cout(c[38]));
grey_box g4(.p(x_reg[7]),.q(y_reg[4]),.ci(c[31]),.si(1'b0),.sum(s[39]),.cout(c[39]));

// STAGE 6
white_box w35(.a(x_reg[0]),.b(y_reg[5]),.ci(c[32]),.si(s[33]),.sum(s[40]),.cout(c[40]));
white_box w36(.a(x_reg[1]),.b(y_reg[5]),.ci(c[33]),.si(s[34]),.sum(s[41]),.cout(c[41]));
white_box w37(.a(x_reg[2]),.b(y_reg[5]),.ci(c[34]),.si(s[35]),.sum(s[42]),.cout(c[42]));
white_box w38(.a(x_reg[3]),.b(y_reg[5]),.ci(c[35]),.si(s[36]),.sum(s[43]),.cout(c[43]));
white_box w39(.a(x_reg[4]),.b(y_reg[5]),.ci(c[36]),.si(s[37]),.sum(s[44]),.cout(c[44]));
white_box w40(.a(x_reg[5]),.b(y_reg[5]),.ci(c[37]),.si(s[38]),.sum(s[45]),.cout(c[45]));
white_box w41(.a(x_reg[6]),.b(y_reg[5]),.ci(c[38]),.si(s[39]),.sum(s[46]),.cout(c[46]));
grey_box g5(.p(x_reg[7]),.q(y_reg[5]),.ci(c[39]),.si(1'b0),.sum(s[47]),.cout(c[47]));

// STAGE 7
white_box w42(.a(x_reg[0]),.b(y_reg[6]),.ci(c[40]),.si(s[41]),.sum(s[48]),.cout(c[48]));
white_box w43(.a(x_reg[1]),.b(y_reg[6]),.ci(c[41]),.si(s[42]),.sum(s[49]),.cout(c[49]));
white_box w44(.a(x_reg[2]),.b(y_reg[6]),.ci(c[42]),.si(s[43]),.sum(s[50]),.cout(c[50]));
white_box w45(.a(x_reg[3]),.b(y_reg[6]),.ci(c[43]),.si(s[44]),.sum(s[51]),.cout(c[51]));
white_box w46(.a(x_reg[4]),.b(y_reg[6]),.ci(c[44]),.si(s[45]),.sum(s[52]),.cout(c[52]));
white_box w47(.a(x_reg[5]),.b(y_reg[6]),.ci(c[45]),.si(s[46]),.sum(s[53]),.cout(c[53]));
white_box w48(.a(x_reg[6]),.b(y_reg[6]),.ci(c[46]),.si(s[47]),.sum(s[54]),.cout(c[54]));
grey_box g6(.p(x_reg[7]),.q(y_reg[6]),.ci(c[47]),.si(1'b0),.sum(s[55]),.cout(c[55]));

// STAGE 8
grey_box g7(.p(x_reg[0]),.q(y_reg[7]),.ci(c[48]),.si(s[49]),.sum(s[56]),.cout(c[56]));
grey_box g8(.p(x_reg[1]),.q(y_reg[7]),.ci(c[49]),.si(s[50]),.sum(s[57]),.cout(c[57]));
grey_box g9(.p(x_reg[2]),.q(y_reg[7]),.ci(c[50]),.si(s[51]),.sum(s[58]),.cout(c[58]));
grey_box g10(.p(x_reg[3]),.q(y_reg[7]),.ci(c[51]),.si(s[52]),.sum(s[59]),.cout(c[59]));
grey_box g11(.p(x_reg[4]),.q(y_reg[7]),.ci(c[52]),.si(s[53]),.sum(s[60]),.cout(c[60]));
grey_box g12(.p(x_reg[5]),.q(y_reg[7]),.ci(c[53]),.si(s[54]),.sum(s[61]),.cout(c[61]));
grey_box g13(.p(x_reg[6]),.q(y_reg[7]),.ci(c[54]),.si(s[55]),.sum(s[62]),.cout(c[62]));
white_box w49(.a(x_reg[7]),.b(y_reg[7]),.ci(c[55]),.si(1'b0),.sum(s[63]),.cout(c[63]));

// addtion stage
full_adder f0(
    .a(s[57]),
    .b(c[56]),
    .cin(1'b1),
    .sum(s[64]),
    .cout(c[64])
);

full_adder f1(
    .a(s[58]),
    .b(c[57]),
    .cin(c[64]),
    .sum(s[65]),
    .cout(c[65])
);

full_adder f2(
    .a(s[59]),
    .b(c[58]),
    .cin(c[65]),
    .sum(s[66]),
    .cout(c[66])
);

full_adder f3(
    .a(s[60]),
    .b(c[59]),
    .cin(c[66]),
    .sum(s[67]),
    .cout(c[67])
);

full_adder f4(
    .a(s[61]),
    .b(c[60]),
    .cin(c[67]),
    .sum(s[68]),
    .cout(c[68])
);

full_adder f5(
    .a(s[62]),
    .b(c[61]),
    .cin(c[68]),
    .sum(s[69]),
    .cout(c[69])
);

full_adder f6(
    .a(s[63]),
    .b(c[62]),
    .cin(c[69]),
    .sum(s[70]),
    .cout(c[70])
);

full_adder f7(
    .a(1'b1),
    .b(c[63]),
    .cin(c[70]),
    .sum(s[71]),
    .cout(c[71])
);


assign z[0]  = s[0];
assign z[1]  = s[8];
assign z[2]  = s[16];
assign z[3]  = s[24];
assign z[4]  = s[32];
assign z[5]  = s[40];
assign z[6]  = s[48];
assign z[7]  = s[56];

assign z[8]  = s[64];
assign z[9]  = s[65];
assign z[10] = s[66];
assign z[11] = s[67];
assign z[12] = s[68];
assign z[13] = s[69];
assign z[14] = s[70];
assign z[15] = s[71];

always @(posedge clk) begin
    if(rst)
        mul_out <= 8'd0;
    else
        mul_out <= z;
end

endmodule