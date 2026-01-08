module seven_seg (num,
    seg);
 input [3:0] num;
 output [6:0] seg;

 wire _00_;
 wire _01_;
 wire _02_;
 wire _03_;
 wire _04_;
 wire _05_;
 wire _06_;
 wire _07_;
 wire _08_;
 wire _09_;
 wire _10_;
 wire _11_;
 wire _12_;
 wire _13_;
 wire _14_;
 wire _15_;
 wire _16_;
 wire _17_;
 wire _18_;
 wire _19_;
 wire _20_;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;

 sky130_fd_sc_hd__inv_2 _21_ (.A(net3),
    .Y(_00_));
 sky130_fd_sc_hd__inv_2 _22_ (.A(net1),
    .Y(_01_));
 sky130_fd_sc_hd__nor2_1 _23_ (.A(net1),
    .B(net2),
    .Y(_02_));
 sky130_fd_sc_hd__nand2_1 _24_ (.A(net3),
    .B(net4),
    .Y(_03_));
 sky130_fd_sc_hd__nand2_1 _25_ (.A(net1),
    .B(net2),
    .Y(_04_));
 sky130_fd_sc_hd__nand2_1 _26_ (.A(_04_),
    .B(net3),
    .Y(_05_));
 sky130_fd_sc_hd__nand2_1 _27_ (.A(_00_),
    .B(net2),
    .Y(_06_));
 sky130_fd_sc_hd__nand2_1 _28_ (.A(_05_),
    .B(_06_),
    .Y(_07_));
 sky130_fd_sc_hd__o32a_1 _29_ (.A1(net1),
    .A2(net2),
    .A3(_03_),
    .B1(net4),
    .B2(_07_),
    .X(net5));
 sky130_fd_sc_hd__and2_1 _30_ (.A(net1),
    .B(net4),
    .X(_08_));
 sky130_fd_sc_hd__o21ai_1 _31_ (.A1(net2),
    .A2(net4),
    .B1(net1),
    .Y(_09_));
 sky130_fd_sc_hd__a21boi_1 _32_ (.A1(_04_),
    .A2(net3),
    .B1_N(net4),
    .Y(_10_));
 sky130_fd_sc_hd__a211o_1 _33_ (.A1(_09_),
    .A2(net3),
    .B1(_02_),
    .C1(_10_),
    .X(net6));
 sky130_fd_sc_hd__nand2b_1 _34_ (.A_N(net2),
    .B(net3),
    .Y(_11_));
 sky130_fd_sc_hd__a21o_1 _35_ (.A1(net1),
    .A2(net2),
    .B1(net3),
    .X(_12_));
 sky130_fd_sc_hd__nand2_1 _36_ (.A(_12_),
    .B(net4),
    .Y(_13_));
 sky130_fd_sc_hd__a22o_1 _37_ (.A1(_12_),
    .A2(net4),
    .B1(_01_),
    .B2(_11_),
    .X(net7));
 sky130_fd_sc_hd__a21o_1 _38_ (.A1(_01_),
    .A2(net2),
    .B1(net3),
    .X(_14_));
 sky130_fd_sc_hd__nor2_1 _39_ (.A(net2),
    .B(_01_),
    .Y(_15_));
 sky130_fd_sc_hd__nand2b_1 _40_ (.A_N(net2),
    .B(net1),
    .Y(_16_));
 sky130_fd_sc_hd__a21oi_1 _41_ (.A1(_00_),
    .A2(_16_),
    .B1(net4),
    .Y(_17_));
 sky130_fd_sc_hd__o21ai_1 _42_ (.A1(net1),
    .A2(net2),
    .B1(net3),
    .Y(_18_));
 sky130_fd_sc_hd__a21o_1 _43_ (.A1(net1),
    .A2(net2),
    .B1(_18_),
    .X(_19_));
 sky130_fd_sc_hd__a22oi_1 _44_ (.A1(_10_),
    .A2(_14_),
    .B1(_17_),
    .B2(_19_),
    .Y(net8));
 sky130_fd_sc_hd__o32a_1 _45_ (.A1(net1),
    .A2(net4),
    .A3(_06_),
    .B1(_15_),
    .B2(_03_),
    .X(net9));
 sky130_fd_sc_hd__o32a_1 _46_ (.A1(net4),
    .A2(_05_),
    .A3(_02_),
    .B1(_15_),
    .B2(_13_),
    .X(net10));
 sky130_fd_sc_hd__nand2_1 _47_ (.A(_06_),
    .B(_11_),
    .Y(_20_));
 sky130_fd_sc_hd__a22oi_1 _48_ (.A1(_08_),
    .A2(_20_),
    .B1(_17_),
    .B2(_18_),
    .Y(net11));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_15 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_16 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_17 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_18 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_19 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_20 ();
 sky130_fd_sc_hd__buf_2 input1 (.A(num[0]),
    .X(net1));
 sky130_fd_sc_hd__buf_2 input2 (.A(num[1]),
    .X(net2));
 sky130_fd_sc_hd__buf_2 input3 (.A(num[2]),
    .X(net3));
 sky130_fd_sc_hd__buf_2 input4 (.A(num[3]),
    .X(net4));
 sky130_fd_sc_hd__buf_1 output5 (.A(net5),
    .X(seg[0]));
 sky130_fd_sc_hd__buf_1 output6 (.A(net6),
    .X(seg[1]));
 sky130_fd_sc_hd__buf_1 output7 (.A(net7),
    .X(seg[2]));
 sky130_fd_sc_hd__buf_1 output8 (.A(net8),
    .X(seg[3]));
 sky130_fd_sc_hd__buf_1 output9 (.A(net9),
    .X(seg[4]));
 sky130_fd_sc_hd__buf_1 output10 (.A(net10),
    .X(seg[5]));
 sky130_fd_sc_hd__buf_1 output11 (.A(net11),
    .X(seg[6]));
 sky130_ef_sc_hd__decap_12 FILLER_0_7 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_33 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_42 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_21 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_35 ();
 sky130_fd_sc_hd__decap_4 FILLER_1_45 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_22 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_32 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_36 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_44 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_39 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_47 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_22 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_16 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_34 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_7 ();
 sky130_fd_sc_hd__decap_4 FILLER_6_24 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_34 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_7 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_37 ();
endmodule
