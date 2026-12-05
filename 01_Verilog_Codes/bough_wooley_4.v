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
    input [3:0]x,y,
    input clk,rst,
    output  [7:0]z,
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

wire [19:0]s;
wire [19:0]c;

// stage 1
white_box w0(.a(x_reg[0]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[0]),.cout(c[0]));
white_box w1(.a(x_reg[1]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[1]),.cout(c[1]));
white_box w2(.a(x_reg[2]),.b(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[2]),.cout(c[2]));
grey_box g0(.p(x_reg[3]),.q(y_reg[0]),.ci(1'b0),.si(1'b0),.sum(s[3]),.cout(c[3]));

// stage 2
white_box w3(.a(x_reg[0]),.b(y_reg[1]),.ci(c[0]),.si(s[1]),.sum(s[4]),.cout(c[4]));
white_box w4(.a(x_reg[1]),.b(y_reg[1]),.ci(c[1]),.si(s[2]),.sum(s[5]),.cout(c[5]));
white_box w5(.a(x_reg[2]),.b(y_reg[1]),.ci(c[2]),.si(s[3]),.sum(s[6]),.cout(c[6]));
grey_box g1(.p(x_reg[3]),.q(y_reg[1]),.ci(c[3]),.si(1'b0),.sum(s[7]),.cout(c[7]));

//stage 3
white_box w6(.a(x_reg[0]),.b(y_reg[2]),.ci(c[4]),.si(s[5]),.sum(s[8]),.cout(c[8]));
white_box w7(.a(x_reg[1]),.b(y_reg[2]),.ci(c[5]),.si(s[6]),.sum(s[9]),.cout(c[9]));
white_box w8(.a(x_reg[2]),.b(y_reg[2]),.ci(c[6]),.si(s[7]),.sum(s[10]),.cout(c[10]));
grey_box g2(.p(x_reg[3]),.q(y_reg[2]),.ci(c[7]),.si(1'b0),.sum(s[11]),.cout(c[11]));

//stage 4
grey_box g3(.p(x_reg[0]),.q(y_reg[3]),.ci(c[8]),.si(s[9]),.sum(s[12]),.cout(c[12]));
grey_box g4(.p(x_reg[1]),.q(y_reg[3]),.ci(c[9]),.si(s[10]),.sum(s[13]),.cout(c[13]));
grey_box g5(.p(x_reg[2]),.q(y_reg[3]),.ci(c[10]),.si(s[11]),.sum(s[14]),.cout(c[14]));
white_box w9(.a(x_reg[3]),.b(y_reg[3]),.ci(c[11]),.si(1'b0),.sum(s[15]),.cout(c[15]));

//addtion stage
full_adder f0(.a(s[13]),.b(c[12]),.cin(1'b1),.sum(s[16]),.cout(c[16]));
full_adder f1(.a(s[14]),.b(c[13]),.cin(c[16]),.sum(s[17]),.cout(c[17]));
full_adder f2(.a(s[15]),.b(c[14]),.cin(c[17]),.sum(s[18]),.cout(c[18]));
full_adder f3(.a(1'b1),.b(c[15]),.cin(c[18]),.sum(s[19]),.cout(c[19]));

assign z[0] = s[0];
assign z[1] = s[4];
assign z[2] = s[8];
assign z[3] = s[12];
assign z[4] = s[16];
assign z[5] = s[17];
assign z[6] = s[18];
assign z[7] = s[19];

always @(posedge clk) begin
    if(rst) 
        mul_out <= 8'd0;
    else
        mul_out <= z;    
end

endmodule