`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//                  arp的发送端
//////////////////////////////////////////////////////////////////////////////////


module arp_tx#(
    parameter       DST_MAC = 48'h60_18_95_5C_C1_AB,   //目的MAC  电脑的MAC地址
    parameter       DST_IP  = 32'hA8_A2_01_0A      ,   //目的IP   PC端的IP地址
    parameter       SR_MAC = 48'h00_0c_0a_01_00_00,    //板子的MAC地址
    parameter       SR_IP  = 32'hA8_A2_01_14           //板子的IP地址
)(
    input                 gmii_clk    ,  //这里用的是PHY给的时钟
    input                 rst_n       ,  //复位信号 低电平有效
    input                 start       ,  //TX模块的起始信号
    input      [15:0]     op          ,  //RX端获取的OP操作码 
    input      [47:0]     dst_mac     ,  //从RX模块获取的MAC地址
    input      [31:0]     dst_ip      ,  //从RX模块获取的IP地址
    output                arp_tx_done ,  //结束信号
    output     [7:0]      arp_tx_data
    );
    localparam              IDLE     = 5'd0,
                            HEAD     = 5'd1,
                            ETH_HEAD = 5'd2,
                            DATA     = 5'd3,
                            CRC      = 5'd4,
                            STOP     = 5'd5;
    reg     [4:0]           cur_stat;
    reg     [4:0]           nex_stat;
    //------------------计时器用于记字节数
    reg     [7:0]           cnt_num ;
    reg     [7:0]           cnt     ;
    //-----------------各个状态下 的数组
    reg   [7:0]   eth_head_reg [13:0] ; //以太网帧头的数组缓存以太网帧头的数据
    reg   [7:0]   eth_arp_reg  [45:0] ; //数据端的内容用于存储arp中的数据  前28个有固定的值 后面的18个数据全为0

//----------------每个状态下的字节数目
    always @(*) begin
        case(cur_stat)
            HEAD    :cnt_num = 8  ;
            ETH_HEAD:cnt_num = 14 ;
            DATA    :cnt_num = 46 ;
            CRC     :cnt_num = 4  ;
            STOP    :cnt_num = 1  ;
        default: cnt_num = 0;
        endcase
    end

    always @(posedge gmii_clk or negedge rst_n) begin
        if(!rst_n)
            cur_stat <= IDLE;
        else
            cur_stat <= nex_stat;
    end
    always @(*) begin
        if(!rst_n)
            nex_stat = IDLE;
        else   begin
            case(cur_stat)
                IDLE    :nex_stat = (start)?HEAD:IDLE;
                HEAD    :nex_stat = (cnt == cnt_num - 1) ? ETH_HEAD :HEAD;
                ETH_HEAD:nex_stat = (cnt == cnt_num - 1) ? DATA : ETH_HEAD;
                DATA    :nex_stat = (cnt == cnt_num - 1) ? CRC : DATA;
                CRC     :nex_stat = (cnt == cnt_num - 1) ? CRC :STOP;
                STOP    :nex_stat = (cnt == cnt_num - 1) ? IDLE : STOP;
            default:nex_stat = IDLE;
            endcase
        end 
    end

//----------对以太网帧头的内容进行赋值
always @(*) begin
    if(cur_stat == IDLE)
        eth_arp_reg[0] = 
        eth_arp_reg[0]
        eth_arp_reg[0]
        eth_arp_reg[0]
        eth_arp_reg[0]

        eth_arp_reg[0]
        eth_arp_reg[0]
        eth_arp_reg[0]
        eth_arp_reg[0]
        eth_arp_reg[0]





        endcase
    end
end










endmodule
