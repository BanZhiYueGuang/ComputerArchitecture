`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/05/11 14:37:09
// Design Name: 
// Module Name: cache_4_way_a_sim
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


`timescale 1ns / 1ps

module cache_4_way_sim;

    // Inputs
    reg clk;
    reg rst;
    reg [31:0] addr;
    reg load;
    reg store;
    reg edit;
    reg invalid;
    reg [2:0] u_b_h_w;
    reg [31:0] din;

    // Outputs
    wire hit;
    wire [31:0] dout;
    wire valid;
    wire dirty;
    wire [22:0] tag;   // TAG_BITS = 23

    // 实例化四路组相连 cache
    cache_4_way_a uut (
        .clk(~clk),          // 与原测试相同，反向时钟
        .rst(rst),
        .addr(addr),
        .load(load),
        .store(store),
        .edit(edit),
        .invalid(invalid),
        .u_b_h_w(u_b_h_w),
        .din(din),
        .hit(hit),
        .dout(dout),
        .valid(valid),
        .dirty(dirty),
        .tag(tag)
    );

    // 时钟生成：周期 20ns
    initial begin
        clk = 1;
        forever #10 clk = ~clk;
    end

    reg [31:0] counter = 0;

    always @(posedge clk) begin
        counter <= counter + 32'b1;

        case (counter)
            // 初始化所有输入
            32'd0: begin
                rst <= 0;
                addr <= 0;
                load <= 0;
                store <= 0;
                edit <= 0;
                invalid <= 0;
                u_b_h_w <= 0;
                din <= 0;
            end

            // ----- 第一步：store 写入 4 个不同地址，填满 set0 的 4 条路 -----
            32'd10: begin
                load <= 0;
                store <= 1;
                edit <= 0;
                din <= 32'h11111111;
                addr <= 32'h00000004;   // set index = 0, way 待替换
            end

            32'd11: begin
                addr <= 32'h0000000C;   // set 0, 不同 tag
            end

            32'd12: begin
                addr <= 32'h00000010;   // set 0, 不同 tag
            end

            32'd13: begin
                addr <= 32'h00000014;   // set 0, 不同 tag
            end

            // ----- 读未命中（读一个不在 cache 中的地址）-----
            32'd14: begin
                load <= 1;
                store <= 0;
                edit <= 0;
                u_b_h_w <= 3'b010;      // LW
                din <= 0;
                addr <= 32'h00000020;   // set 0, 新 tag → miss
            end

            // ----- 读命中（之前 store 过的地址）-----
            32'd15: begin
                u_b_h_w <= 3'b010;
                addr <= 32'h00000010;   // 之前写入过，应命中
            end

            // ----- 写未命中（edit miss）-----
            32'd16: begin
                load <= 0;
                store <= 0;
                edit <= 1;
                u_b_h_w <= 3'b010;
                din <= 32'h22222222;
                addr <= 32'h00000024;   // set 0, 新 tag → miss
            end

            // ----- 写命中（edit hit）-----
            32'd17: begin
                u_b_h_w <= 3'b010;
                addr <= 32'h00000014;   // 之前 store 过的地址，应命中
            end

            // ----- 读 set0 的 way0 地址，使其成为最近使用（更新 pLRU）-----
            32'd18: begin
                load <= 1;
                store <= 0;
                edit <= 0;
                u_b_h_w <= 3'b010;
                din <= 0;
                addr <= 32'h00000004;   // way0 的地址
            end

            // ----- store 到一个新地址，触发替换：pLRU 会选中最近最少使用的路 -----
            // 此时 set0 内 pLRU 状态应指向 way1 或 way2/3 中的某一非最近使用的路
            32'd19: begin
                load <= 0;
                store <= 1;
                edit <= 0;
                u_b_h_w <= 3'b010;
                din <= 32'h33333333;
                addr <= 32'h00000204;   // 与之前所有地址不同的 tag，但 set index 仍为 0
            end

            // ----- edit 该新行，置 dirty 并更新 pLRU -----
            32'd20: begin
                load <= 0;
                store <= 0;
                edit <= 1;
                u_b_h_w <= 3'b010;
                din <= 32'h44444444;
                addr <= 32'h00000204;   // 与上一步相同地址，应命中并置 dirty
            end

            // ----- 再次读 way0 地址，刷新其 pLRU 状态 -----
            32'd21: begin
                load <= 1;
                store <= 0;
                edit <= 0;
                u_b_h_w <= 3'b010;
                din <= 0;
                addr <= 32'h00000004;
            end

            // ----- 读另一个新地址，应未命中，此时观察输出 valid/dirty 是否为被替换路的正确值 -----
            32'd22: begin
                load <= 1;
                store <= 0;
                edit <= 0;
                u_b_h_w <= 3'b010;
                din <= 0;
                addr <= 32'h00000404;   // set 0, 新 tag → miss
            end

            // ----- 执行 store 分配新行，替换应发生在 pLRU 指向的那一路 -----
            32'd23: begin
                load <= 0;
                store <= 1;
                edit <= 0;
                u_b_h_w <= 3'b010;
                din <= 32'h55555555;
                addr <= 32'h00000404;
            end

            // ----- 测试结束，清空所有操作 -----
            default: begin
                load <= 0;
                store <= 0;
                edit <= 0;
                din <= 0;
                addr <= 0;
            end
        endcase
    end

endmodule
