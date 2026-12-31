`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//                         将GMII转换为RGMII
//将内部信号整理发送出去 把8位并行数据转换为4位并行数据
//这里用的是ODDR  
//////////////////////////////////////////////////////////////////////////////////


module RGMII(
    input                 RX_CLK ,
    input                 RX_DV  ,
    input                 RX_ER  ,
    input    [7:0]        RX_D   ,
    output                TX_CLK ,
    output                TX_CTL ,       // RX_DV和RX_ER组合而来的
    output   [3:0]        TX_D 
    );
    wire    [1:0]        TX_CTL_REG;
    assign     TX_CTL_REG[0] = RX_DV ;
    assign     TX_CTL_REG[1] = RX_ER ;

    ODDR #(
       .DDR_CLK_EDGE("SAME_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE" 
       .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
       .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
    ) ODDR_inst (
       .Q(TX_CTL),   // 1-bit DDR output
       .C(RX_CLK),   // 1-bit clock input
       .CE(1'd1), // 1-bit clock enable input
       .D1(TX_CTL_REG[0]), // 1-bit data input (positive edge)
       .D2(TX_CTL_REG[1]), // 1-bit data input (negative edge)
       .R(1'b0),   // 1-bit reset
       .S(1'b0)    // 1-bit set
    );

    genvar  i;
    generate  for ( i = 0 ;  i < 4 ;i = i + 1 )begin
        ODDR #(
      .DDR_CLK_EDGE("SAME_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE" 
      .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
      .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
   ) ODDR_inst (
      .Q(TX_D),   // 1-bit DDR output
      .C(RX_CLK),   // 1-bit clock input
      .CE(1'b1), // 1-bit clock enable input
      .D1(RX_D[i]), // 1-bit data input (positive edge)
      .D2(RX_D[i + 4]), // 1-bit data input (negative edge)
      .R(R),   // 1-bit reset
      .S(S)    // 1-bit set
   );
    end
    endgenerate


endmodule