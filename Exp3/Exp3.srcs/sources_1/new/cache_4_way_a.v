`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/05/10 21:27:14
// Design Name: 
// Module Name: cache_4_way_a
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


// | ----------- address 32 ----------- |
// | 31   8 | 7     4 | 3    2 | 1    0 |
// | tag 24 | index 4 | word 2 | byte 2 |
// addr is addressed by bytes
//`include "addr_define.vh"
module cache_4_way_a(
	input wire clk,  // clock
	input wire rst,  // reset
	input wire [ADDR_BITS-1:0] addr,  // address
    input wire load,    //  read refreshes recent bit
	input wire store,  // set valid to 1 and reset dirty to 0
	input wire edit,  // set dirty to 1
	input wire invalid,  // reset valid to 0
    input wire [2:0] u_b_h_w, // select signed or not & data width
                              // please refer to definition of LB, LH, LW, LBU, LHU in RV32I Instruction Set  
	input wire [31:0] din,  // data write in
	output reg hit = 0,  // hit or not
	output reg [31:0] dout = 0,  // data read out
	output reg valid = 0,  // valid bit
	output reg dirty = 0,  // dirty bit
	output reg [TAG_BITS-1:0] tag = 0  // tag bits
	);

    `include "addr_define_4.vh"

    // 读取cache得到的数据
    wire [31:0] word1, word2,word3,word4;
    wire [15:0] half_word1, half_word2,half_word3,half_word4;
    wire [7:0]  byte1, byte2,byte3,byte4;
    // 读取cache得到的信号
    wire [2:0] tree;// tree[2]指向最近哪一半没被访问，tree[1]指向左半边最近哪个未被访问，tree[0]指向右边
    wire valid1, valid2,valid3,valid4;
    wire dirty1, dirty2,dirty3,dirty4;
    wire [TAG_BITS-1:0] tag1, tag2,tag3,tag4;
    wire hit1, hit2,hit3,hit4;

    // 每一个元素都有
    reg [ELEMENT_NUM-1:0] inner_valid = 0;
    reg [ELEMENT_NUM-1:0] inner_dirty = 0;
    
    reg [2:0] inner_tree [0:15];// tree按照set进行存储
    reg [TAG_BITS-1:0] inner_tag [0:ELEMENT_NUM-1];
    // 64 elements, 2 ways set associative => 32 sets
    
    reg [31:0] inner_data [0:ELEMENT_NUM*ELEMENT_WORDS-1];// 按word来进行映射

    // initialize tag and data with 0
    integer i;
    initial begin
        for (i = 0; i < ELEMENT_NUM; i = i + 1)
            inner_tag[i] = 24'b0;

        for (i = 0; i < ELEMENT_NUM*ELEMENT_WORDS; i = i + 1)
            inner_data[i] = 32'b0;
            
        for (i = 0;i < 16;i = i + 1)
            inner_tree[i] = 3'b0;
    end

    // the bits in an input address:
    wire [TAG_BITS-1:0] addr_tag;
    wire [SET_INDEX_WIDTH-1:0] addr_index;     // idx of set
    wire [ELEMENT_INDEX_WIDTH-1:0] addr_element1;// addr_block
    wire [ELEMENT_INDEX_WIDTH-1:0] addr_element2;     // idx of element
    wire [ELEMENT_INDEX_WIDTH-1:0] addr_element3;// addr_index + block_offset(0,1,2,3)
    wire [ELEMENT_INDEX_WIDTH-1:0] addr_element4;
    wire [ELEMENT_INDEX_WIDTH+ELEMENT_WORDS_WIDTH-1:0] addr_word1;
    wire [ELEMENT_INDEX_WIDTH+ELEMENT_WORDS_WIDTH-1:0] addr_word2; // addr_block + word_offset(0,1,2,3)
    wire [ELEMENT_INDEX_WIDTH+ELEMENT_WORDS_WIDTH-1:0] addr_word3;
    wire [ELEMENT_INDEX_WIDTH+ELEMENT_WORDS_WIDTH-1:0] addr_word4;
    
    reg [ELEMENT_INDEX_WIDTH+ELEMENT_WORDS_WIDTH-1:0] addr_word_s;

    assign addr_tag = addr[ADDR_BITS-1:ADDR_BITS-TAG_BITS];// 31：8             //need to fill in
    assign addr_index = addr[ADDR_BITS-TAG_BITS-1:ADDR_BITS-TAG_BITS-SET_INDEX_WIDTH];// 7：4           //need to fill in
    assign addr_element1 = {addr_index, 2'b00};// 这是为了取对应的index下cache的值，第一个set // 增加一位相当于乘以4，能够对应到连续存储的inner寄存器上
    assign addr_element2 = {addr_index, 2'b01};// 第二个set      //need to fill in
    assign addr_element3 = {addr_index, 2'b10};// 因为index位数发生了变化，后面填补的offset也要发生想要的变化
    assign addr_element4 = {addr_index, 2'b11};// 表示该index下不同路的block地址
    // 这个已经对应到相应到word位置了
    assign addr_word1 = {addr_element1, addr[ELEMENT_WORDS_WIDTH+WORD_BYTES_WIDTH-1:WORD_BYTES_WIDTH]};// 最低的两位是word内byte的index，不需要考虑
    assign addr_word2 = {addr_element2, addr[ELEMENT_WORDS_WIDTH+WORD_BYTES_WIDTH-1:WORD_BYTES_WIDTH]};           //need to fill in
    assign addr_word3 = {addr_element3, addr[ELEMENT_WORDS_WIDTH+WORD_BYTES_WIDTH-1:WORD_BYTES_WIDTH]};
    assign addr_word4 = {addr_element4, addr[ELEMENT_WORDS_WIDTH+WORD_BYTES_WIDTH-1:WORD_BYTES_WIDTH]};// 因为访问的是word，再小的也要先有word

    assign word1 = inner_data[addr_word1];
    assign word2 = inner_data[addr_word2];                //need to fill in
    assign word3 = inner_data[addr_word3];
    assign word4 = inner_data[addr_word4];
    assign half_word1 = addr[1] ? word1[31:16] : word1[15:0];// 半个word，根据地址第1位决定前后哪个半个
    assign half_word2 = addr[1] ? word2[31:16] : word2[15:0];           //need to fill in
    assign half_word3 = addr[1] ? word3[31:16] : word3[15:0];
    assign half_word4 = addr[1] ? word4[31:16] : word4[15:0];
    assign byte1 = addr[1] ?
                    addr[0] ? word1[31:24] : word1[23:16] :// this : belongs to the first ?
                    addr[0] ? word1[15:8] :  word1[7:0]   ;
    assign byte2 = addr[1] ?
                    addr[0] ? word2[31:24] : word2[23:16] :
                    addr[0] ? word2[15:8] : word2[7:0]    ;                //need to fill in
    assign byte3 = addr[1] ?
                    addr[0] ? word3[31:24] : word3[23:16] :
                    addr[0] ? word3[15:8] : word3[7:0]    ;
    assign byte4 = addr[1] ?
                    addr[0] ? word4[31:24] : word4[23:16] :
                    addr[0] ? word4[15:8] : word4[7:0]    ;
                    
    assign tree = inner_tree[addr_index];
    
    assign valid1 = inner_valid[addr_element1];
    assign valid2 = inner_valid[addr_element2];               //need to fill in
    assign valid3 = inner_valid[addr_element3];
    assign valid4 = inner_valid[addr_element4];
    assign dirty1 = inner_dirty[addr_element1];
    assign dirty2 = inner_dirty[addr_element2];               //need to fill in
    assign dirty3 = inner_dirty[addr_element3];
    assign dirty4 = inner_dirty[addr_element4];
    assign tag1 = inner_tag[addr_element1];
    assign tag2 = inner_tag[addr_element2];                 //need to fill in
    assign tag3 = inner_tag[addr_element3];
    assign tag4 = inner_tag[addr_element4];

    assign hit1 = valid1 & (tag1 == addr_tag);
    assign hit2 = valid2 & (tag2 == addr_tag);                 //need to fill in
    assign hit3 = valid3 & (tag3 == addr_tag);
    assign hit4 = valid4 & (tag4 == addr_tag);

    always @ (posedge clk) begin // 与此同时，新的addr来到，能够访问到对应的位置
        // 0left and 1 right表示最近没被使用的
        valid <= (tree[2]==1'b0) ? ((tree[1]==1'b0) ? valid1 : valid2) : ((tree[0]==1'b0) ? valid3 : valid4);// 只考虑write miss的时候的逻辑                  //need to fill in
        dirty <= (tree[2]==1'b0) ? ((tree[1]==1'b0) ? dirty1 : dirty2) : ((tree[0]==1'b0) ? dirty3 : dirty4);// ditry也是考虑write miss的时候有，准备写回                //need to fill in
        tag <= hit1 ? tag1 : hit2 ? tag2 : hit3 ? tag3 : hit4 ? tag4 : 23'b0;                    //need to fill in
        hit <= hit1 | hit2 | hit3 | hit4;                    //need to fill in
        
        // read $ with load==0 means moving data from $ to mem
        // no need to update recent bit
        // otherwise the refresh process will be affected
        if (load) begin// into cpu
            if (hit1) begin
                dout <=
                    u_b_h_w[1] ? word1 :
                    u_b_h_w[0] ? {u_b_h_w[2] ? 16'b0 : {16{half_word1[15]}}, half_word1} :// 符号位补齐
                    {u_b_h_w[2] ? 24'b0 : {24{byte1[7]}}, byte1};
                
                // inner_recent will be refreshed only on r/w hit
                // (including the r/w hit after miss and replacement)
                inner_tree[addr_index][2] = 1'b1;
                inner_tree[addr_index][1] = 1'b1;
//                inner_recent[addr_element1] <= 1'b1;
//                inner_recent[addr_element2] <= 1'b0;
                //valid = valid1;
            end
            else if (hit2) begin
                dout <=
                    u_b_h_w[1] ? word2 :
                    u_b_h_w[0] ? {u_b_h_w[2] ? 16'b0 : {16{half_word2[15]}}, half_word2} :
                    {u_b_h_w[2] ? 24'b0 : {24{byte2[7]}}, byte2};
                inner_tree[addr_index][2] = 1'b1;
                inner_tree[addr_index][1] = 1'b0;
//                inner_recent[addr_element2] <= 1'b1;
//                inner_recent[addr_element1] <= 1'b0;
                //valid = valid2;
            end
            else if (hit3) begin
                dout <=
                    u_b_h_w[1] ? word3 :
                    u_b_h_w[0] ? {u_b_h_w[2] ? 16'b0 : {16{half_word3[15]}}, half_word3} :
                    {u_b_h_w[2] ? 24'b0 : {24{byte3[7]}}, byte3};
                inner_tree[addr_index][2] = 1'b0;
                inner_tree[addr_index][0] = 1'b1;
            end
            else if (hit4) begin
                dout <=
                    u_b_h_w[1] ? word4 :
                    u_b_h_w[0] ? {u_b_h_w[2] ? 16'b0 : {16{half_word4[15]}}, half_word4} :
                    {u_b_h_w[2] ? 24'b0 : {24{byte4[7]}}, byte4};
                inner_tree[addr_index][2] = 1'b0;
                inner_tree[addr_index][1] = 1'b0;
            end
            else begin
                // 如果都没命中，准备替换
                dout <= inner_data[(tree[2]==1'b0) ? ((tree[1]==1'b0) ? addr_word1 : addr_word2) : ((tree[0]==1'b0) ? addr_word3 : addr_word4)];
                //dout <= inner_data[ recent1 ? addr_word2 : addr_word1 ];
                //valid <= 1'b0;// this miss 看另外一路的想法
            end
        end


        if (edit) begin// edit data in memory or cache
            if (hit1) begin
                inner_data[addr_word1] <= 
                    u_b_h_w[1] ?        // word?
                        din
                    :
                        u_b_h_w[0] ?    // half word?
                            addr[1] ?       // upper / lower?
                                {din[15:0], word1[15:0]} 
                            :
                                {word1[31:16], din[15:0]} 
                        :   // byte
                            addr[1] ?
                                addr[0] ?
                                    {din[7:0], word1[23:0]}   // 11
                                :
                                    {word1[31:24], din[7:0], word1[15:0]} // 10
                            :
                                addr[0] ?
                                    {word1[31:16], din[7:0], word1[7:0]}   // 01
                                :
                                    {word1[31:8], din[7:0]} // 00
                ;
                inner_dirty[addr_element1] <= 1'b1;
                inner_tree[addr_index][2] = 1'b1;
                inner_tree[addr_index][1] = 1'b1;
//                inner_recent[addr_element1] <= 1'b1;
//                inner_recent[addr_element2] <= 1'b0;
            end
            else if (hit2) begin
                inner_data[addr_word2] <= 
                    u_b_h_w[1] ?        // word?
                        din
                    :
                        u_b_h_w[0] ?    // half word?
                            addr[1] ?       // upper / lower?
                                {din[15:0], word2[15:0]} 
                            :
                                {word2[31:16], din[15:0]} 
                        :   // byte
                            addr[1] ?
                                addr[0] ?
                                    {din[7:0], word2[23:0]}   // 11
                                :
                                    {word2[31:24], din[7:0], word2[15:0]} // 10
                            :
                                addr[0] ?
                                    {word2[31:16], din[7:0], word2[7:0]}   // 01
                                :
                                    {word2[31:8], din[7:0]} // 00
                ;
                inner_dirty[addr_element2] <= 1'b1;
                inner_tree[addr_index][2] = 1'b1;
                inner_tree[addr_index][1] = 1'b0;
//                inner_recent[addr_element2] <= 1'b1;
//                inner_recent[addr_element1] <= 1'b0;
            end
            else if (hit3) begin
                inner_data[addr_word3] <= 
                    u_b_h_w[1] ?        // word?
                        din
                    :
                        u_b_h_w[0] ?    // half word?
                            addr[1] ?       // upper / lower?
                                {din[15:0], word3[15:0]} 
                            :
                                {word3[31:16], din[15:0]} 
                        :   // byte
                            addr[1] ?
                                addr[0] ?
                                    {din[7:0], word3[23:0]}   // 11
                                :
                                    {word3[31:24], din[7:0], word3[15:0]} // 10
                            :
                                addr[0] ?
                                    {word3[31:16], din[7:0], word3[7:0]}   // 01
                                :
                                    {word3[31:8], din[7:0]} // 00
                ;
                inner_dirty[addr_element3] <= 1'b1;
                inner_tree[addr_index][2] = 1'b0;
                inner_tree[addr_index][0] = 1'b1;
//                inner_recent[addr_element2] <= 1'b1;
//                inner_recent[addr_element1] <= 1'b0;
            end
            else if (hit4) begin
                inner_data[addr_word4] <= 
                    u_b_h_w[1] ?        // word?
                        din
                    :
                        u_b_h_w[0] ?    // half word?
                            addr[1] ?       // upper / lower?
                                {din[15:0], word4[15:0]} 
                            :
                                {word4[31:16], din[15:0]} 
                        :   // byte
                            addr[1] ?
                                addr[0] ?
                                    {din[7:0], word4[23:0]}   // 11
                                :
                                    {word4[31:24], din[7:0], word4[15:0]} // 10
                            :
                                addr[0] ?
                                    {word4[31:16], din[7:0], word4[7:0]}   // 01
                                :
                                    {word4[31:8], din[7:0]} // 00
                ;
                inner_dirty[addr_element4] <= 1'b1;
                inner_tree[addr_index][2] = 1'b0;
                inner_tree[addr_index][1] = 1'b0;
//                inner_recent[addr_element2] <= 1'b1;
//                inner_recent[addr_element1] <= 1'b0;
            end
        end

        if (store) begin // into the memory
            if(hit1) begin
                inner_data[addr_word1] <= din;
                // for store,if it already exits,valid,dirty should keep stay
            end else if(hit2) begin
                inner_data[addr_word2] <= din;
            end else if(hit3) begin
                inner_data[addr_word3] <= din;
            end else if(hit4) begin
                inner_data[addr_word4] <= din;
            end else begin// note that hit is a register variable
                if(tree[2]==1'b0) begin
                    if(tree[1]==1'b0) begin
                        inner_data[addr_word1] <= din;
                        inner_valid[addr_element1] <= 1'b1;
                        inner_dirty[addr_element1] <= 1'b0;
                        inner_tag[addr_element1] <= addr_tag;
                        inner_tree[addr_index][2] <= 1'b1;
                        inner_tree[addr_index][1] <= 1'b1;
                    end
                    else begin
                        inner_data[addr_word2] <= din;
                        inner_valid[addr_element2] <= 1'b1;
                        inner_dirty[addr_element2] <= 1'b0;
                        inner_tag[addr_element2] <= addr_tag;
                        inner_tree[addr_index][2] <= 1'b1;
                        inner_tree[addr_index][1] <= 1'b0;
                    end
                end
                else begin
                    if(tree[0]==1'b0) begin
                        inner_data[addr_word3] <= din;
                        inner_valid[addr_element3] <= 1'b1;
                        inner_dirty[addr_element3] <= 1'b0;
                        inner_tag[addr_element3] <= addr_tag;
                        inner_tree[addr_index][2] <= 1'b0;
                        inner_tree[addr_index][0] <= 1'b1;
                    end
                    else begin
                        inner_data[addr_word4] <= din;
                        inner_valid[addr_element4] <= 1'b1;
                        inner_dirty[addr_element4] <= 1'b0;
                        inner_tag[addr_element4] <= addr_tag;
                        inner_tree[addr_index][2] <= 1'b0;
                        inner_tree[addr_index][0] <= 1'b0;
                    end
                end
            end
        end

        // not used currently, can be used to reset the cache.
        if (invalid) begin
            inner_tree[addr_index] <= 3'b000;
//            inner_recent[addr_element1] <= 1'b0;
//            inner_recent[addr_element2] <= 1'b0;
            inner_valid[addr_element1] <= 1'b0;
            inner_valid[addr_element2] <= 1'b0;
            inner_valid[addr_element3] <= 1'b0;
            inner_valid[addr_element4] <= 1'b0;
            inner_dirty[addr_element1] <= 1'b0;
            inner_dirty[addr_element2] <= 1'b0;
            inner_dirty[addr_element3] <= 1'b0;
            inner_dirty[addr_element4] <= 1'b0;
        end
    end

endmodule

