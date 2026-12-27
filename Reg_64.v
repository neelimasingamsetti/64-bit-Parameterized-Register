module register #(parameter WIDTH=64)(
  input [WIDTH-1:0] opA,
  input [WIDTH-1:0] opB,
  input [4:0] sel,
  input clk,
  input rst,
  output reg [WIDTH-1:0] y,
  output reg carry,
  output reg zero,
  output reg overflow,
  output reg div_by_zero
);
  reg [WIDTH:0]temp;
  always@(posedge clk or posedge rst) begin
      if(rst) begin
        zero <= 1;
      carry <= 0;
      overflow <= 0;
      y <= {WIDTH{1'b0}};
        div_by_zero <= 0;
        temp=0;
      end
      else begin
        temp=0;
        carry <= 0;
        overflow <= 0;
        div_by_zero <= 0;
        
      case(sel)
        //ADD
        5'd0:begin
            temp = {1'b0, opA} + {1'b0, opB};
            carry <= temp[WIDTH];
            overflow <= (opA[WIDTH-1] == opB[WIDTH-1]) && (temp[WIDTH-1] != opA[WIDTH-1]);
          end
        
        //SUB
        5'd1:begin
            temp = opA - opB;
          carry<=(opA>=opB);
            overflow <= (opA[WIDTH-1] != opB[WIDTH-1]) && (temp[WIDTH-1] != opA[WIDTH-1]);
          end
        
        //MUL
        5'd2: begin
          temp = opA * opB; 
        end
        
        //DIV
        5'd3:begin
           if(opB == 0)begin
               temp = 0;
               div_by_zero <= 1;
             end else begin
               temp = opA/opB;
           end
         end
        
        //MOD
        5'd4: begin
          if (opB == 0) begin
            temp        = 0;
            div_by_zero <= 1'b1;
          end 
          else begin
            temp = opA%opB;
          end
        end
        
        //AND
        5'd5:begin
          temp=opA&opB;
        end
        
        //OR
        5'd6:begin
          temp=opA|opB;
        end
        
        //XOR
        5'd7:begin
          temp=opA^opB;
        end
        
        // Left Shift
        5'd8: begin
          temp = opA << opB[$clog2(WIDTH)-1:0];
        end


        // Right Shift
        5'd9: begin
          temp = opA >> opB[$clog2(WIDTH)-1:0];
        end


        // NAND
        5'd10: begin
          temp = ~(opA & opB);
        end


        // NOR
        5'd11: begin
          temp = ~(opA | opB);
        end


        // XNOR
        5'd12: begin
          temp = ~(opA ^ opB);
        end
        
        default:begin
          temp = 0;
        end
      endcase
        
        y <= temp[WIDTH-1:0];
        
        if ((sel == 5'd3 || sel == 5'd4) && opB == 0) begin
        zero <= 1'b1;
        end
        else begin
            zero <= (temp[WIDTH-1:0] == 0);
        end
      end
  end
endmodule
