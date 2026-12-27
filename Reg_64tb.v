module calculator_tb #(parameter WIDTH=64);
  reg [WIDTH-1:0] opA;
  reg [WIDTH-1:0] opB;
  reg [4:0] sel;
  reg clk;
  reg rst;
  wire [WIDTH-1:0] y;
  wire carry;
  wire zero;
  wire overflow;
  wire div_by_zero;
  always #5 clk=~clk;
  
  calculator DUT(
    .opA(opA),
    .opB(opB),
    .sel(sel),
    .clk(clk),
    .rst(rst),
    .y(y),
    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .div_by_zero(div_by_zero));
  initial begin
    $monitor("time=%0t opA=%h opB=%h sel=%b clk=%b,rst=%b y=%h carry=%b zero=%b overflow=%b div_by_zero=%b",
             $time,opA,opB,sel,clk,rst,y,carry,zero,overflow,div_by_zero);
    clk=0;
    rst=1;
    opA=0;
    opB=0;
    sel=0;
    
    #10;
    rst=0;
    
    #10;
    
    opA=64'd13;
    opB=64'd7;
    sel=5'd0; //ADD
    #10;
    
    opA=64'd19;
    opB=64'd20;
    sel=5'd1;  //SUB
    #10;
    
    opA=64'd9;
    opB=64'd1;
    sel=5'd2;  //MUL
    #10;
    
    opA=64'd12;
    opB=64'd7;
    sel=5'd3;  //DIV
    #10;
    
    opA=64'd19;
    opB=64'd18;
    sel=5'd4;  //MOD
    #10;
    
    
    opA=64'd17;
    opB=64'd6;
    sel=5'd5;  //AND
    #10;
    
    opA=64'd2;
    opB=64'd3;
    sel=5'd6;  //OR
    #10;
    
    opA=64'd10;
    opB=64'd7;
    sel=5'd7;  //XOR
    #10;
    
    opA=64'd14;
    opB=64'd5;
    sel=5'd8;  //Left Shift
    #10;
    
    opA=64'd26;
    opB=64'd2;
    sel=5'd9;  //Right Shift
    #10;
    
    opA=64'd3;
    opB=64'd19;
    sel=5'd10;  //NAND
    #10;
    
    opA=64'd12;
    opB=64'd2;
    sel=5'd11;  //NOR
    #10;
    
    opA=64'd13;
    opB=64'd16;
    sel=5'd12;  //XNOR
    #10;
    
    opA = 64'd100;
    opB = 64'd0;
    sel = 5'd3;   // DIV BY ZERO
    #10;

   opA = 64'd100;
   opB = 64'd0;
   sel = 5'd4;   // MOD BY ZERO
    #10;
    
    opA = 64'h7FFF_FFFF_FFFF_FFFF;
    opB = 64'd1;
    sel = 5'd0;
    #10;
    
    opA = 64'hFFFF_FFFF_FFFF_FFFF;
    opB = 64'd1;
    sel = 5'd0;
    #10;
    
    $finish;
  end
endmodule
    
