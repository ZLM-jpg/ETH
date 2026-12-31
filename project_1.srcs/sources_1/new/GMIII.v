`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//                   用于接收外部时钟 
//                  RGMII 转位 GMII
// 这里用的是全局时钟 BUFG（全局时钟缓冲器）和BUFIO（I/O 时钟缓冲器）
//////////////////////////////////////////////////////////////////////////////////


module GMIII(
    input                    RX_CLK ,
    input                    RX_CTL ,
    input      [3:0]         RX_D   ,
    output                   TX_CLK ,
    output                   TX_ER  ,
    output                   TX_DV  ,
    output     [7:0]         TX_D
    );

    wire               RX_CLK_REG;
    BUFIO BUFIO_inst (
      .O(RX_CLK_REG), // 1-bit output: Clock output (connect to I/O clock loads).
      .I(RX_CLK)  // 1-bit input: Clock input (connect to an IBUF or BUFMR).
   );

    BUFG BUFG_inst (
      .O(TX_CLK), // 1-bit output: Clock output
      .I(RX_CLK_REG)  // 1-bit input: Clock input
   );

    IDDR #(
      .DDR_CLK_EDGE("SAME_EDGE_PIPELINED"), // "OPPOSITE_EDGE", "SAME_EDGE" 
                                      //    or "SAME_EDGE_PIPELINED" 
      .INIT_Q1(1'b0), // Initial value of Q1: 1'b0 or 1'b1
      .INIT_Q2(1'b0), // Initial value of Q2: 1'b0 or 1'b1
      .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
   ) IDDR_inst (
      .Q1(TX_ER), // 1-bit output for positive edge of clock
      .Q2(TX_DV), // 1-bit output for negative edge of clock
      .C(TX_CLK),   // 1-bit clock input
      .CE(1'b1), // 1-bit clock enable input
      .D(RX_CTL),   // 1-bit DDR data input
      .R(1'b0),   // 1-bit reset
      .S(1'b0)    // 1-bit set
   );

    genvar  i;
    generate  for(i = 0 ; i < 4 ; i = i + 1)begin
        IDDR #(
          .DDR_CLK_EDGE("SAME_EDGE_PIPELINED"), // "OPPOSITE_EDGE", "SAME_EDGE" 
                                          //    or "SAME_EDGE_PIPELINED" 
          .INIT_Q1(1'b0), // Initial value of Q1: 1'b0 or 1'b1
          .INIT_Q2(1'b0), // Initial value of Q2: 1'b0 or 1'b1
          .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
        ) IDDR_inst (
           .Q1(TX_D[i]), // 1-bit output for positive edge of clock
           .Q2(TX_D[i + 4]), // 1-bit output for negative edge of clock
           .C(TX_CLK),   // 1-bit clock input
           .CE(1'b1), // 1-bit clock enable input
           .D(RX_D[i]),   // 1-bit DDR data input
           .R(1'b0),   // 1-bit reset
           .S(1'b0)    // 1-bit set
        );   
    end 
    endgenerate







endmodule
