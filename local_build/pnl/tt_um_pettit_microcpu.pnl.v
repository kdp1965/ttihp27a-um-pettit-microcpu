module tt_um_pettit_microcpu (clk,
    rst_n,
    VPWR,
    VGND,
    ui_in,
    uo_out);
 input clk;
 input rst_n;
 inout VPWR;
 inout VGND;
 input [7:0] ui_in;
 output [7:0] uo_out;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire \a[0] ;
 wire \a[1] ;
 wire \a[2] ;
 wire \a[3] ;
 wire c;
 wire idle;
 wire \inc[3] ;
 wire \ins[0] ;
 wire \ins[1] ;
 wire \ins[2] ;
 wire jt;
 wire k;
 wire kp;
 wire \pc[0] ;
 wire \pc[10] ;
 wire \pc[11] ;
 wire \pc[1] ;
 wire \pc[2] ;
 wire \pc[3] ;
 wire \pc[4] ;
 wire \pc[5] ;
 wire \pc[6] ;
 wire \pc[7] ;
 wire \pc[8] ;
 wire \pc[9] ;
 wire pend;
 wire \ph[0] ;
 wire \ph[1] ;
 wire \r0[0] ;
 wire \r0[1] ;
 wire \r0[2] ;
 wire \r0[3] ;
 wire \r1[0] ;
 wire \r1[1] ;
 wire \r1[2] ;
 wire \r1[3] ;
 wire \r2[0] ;
 wire \r2[1] ;
 wire \r2[2] ;
 wire \r2[3] ;
 wire \r3[0] ;
 wire \r3[1] ;
 wire \r3[2] ;
 wire \r3[3] ;
 wire z;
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
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire clknet_0_clk;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;

 sg13cmos5l_decap_8 FILLER_0_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_139 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_35 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_0_59 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_130 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_132 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_26 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_54 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_10_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_92 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_158 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_24 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_55 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_12_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_13_129 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_24 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_26 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_70 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_9 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_14_132 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_14_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_102 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_15_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_68 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_120 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_141 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_143 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_148 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_154 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_32 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_34 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_50 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_52 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_58 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_79 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_94 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_111 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_131 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_2_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_90 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_92 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_100 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_102 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_119 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_121 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_35 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_79 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_94 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_139 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_154 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_4_36 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_79 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_128 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_24 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_68 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_70 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_145 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_35 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_45 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_90 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_92 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_105 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_13 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_132 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_8_124 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_8_138 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_43 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_54 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_8_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_114 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_9_97 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_99 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _176_ (.VDD(VPWR),
    .Y(_146_),
    .A(k),
    .VSS(VGND));
 sg13cmos5l_inv_1 _177_ (.VDD(VPWR),
    .Y(_147_),
    .A(net13),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _178_ (.Y(_155_),
    .A(net10),
    .B(ui_in[6]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _179_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(net14),
    .C1(_080_),
    .B1(_079_),
    .A1(net13),
    .Y(_081_),
    .A2(_077_));
 sg13cmos5l_a21o_1 _180_ (.A2(_076_),
    .A1(_073_),
    .B1(_081_),
    .X(_082_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _181_ (.A(jt),
    .B(_158_),
    .Y(_083_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _182_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_158_),
    .A2(_082_),
    .Y(_008_),
    .B1(_083_));
 sg13cmos5l_nand2_1 _183_ (.Y(_084_),
    .A(\r0[3] ),
    .B(net5),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _184_ (.Y(_085_),
    .B1(net1),
    .B2(\pc[6] ),
    .A2(net3),
    .A1(\r2[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _185_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\pc[1] ),
    .A2(net2),
    .Y(_086_),
    .B1(net6));
 sg13cmos5l_nand3_1 _186_ (.B(_085_),
    .C(_086_),
    .A(_084_),
    .Y(_087_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _187_ (.B1(_087_),
    .VDD(VPWR),
    .Y(_088_),
    .VSS(VGND),
    .A1(z),
    .A2(net9));
 sg13cmos5l_inv_1 _188_ (.VDD(VPWR),
    .Y(uo_out[1]),
    .A(_088_),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _189_ (.Y(_156_),
    .A(net11),
    .B(ui_in[7]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _190_ (.Y(_089_),
    .A(_153_),
    .B(_050_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _191_ (.B1(_039_),
    .VDD(VPWR),
    .Y(_090_),
    .VSS(VGND),
    .A1(_038_),
    .A2(_049_));
 sg13cmos5l_mux2_1 _192_ (.A0(k),
    .A1(_090_),
    .S(_089_),
    .X(_007_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _193_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(\pc[5] ),
    .A2(net1),
    .Y(_091_),
    .B1(net6));
 sg13cmos5l_nand2_1 _194_ (.Y(_092_),
    .A(\pc[0] ),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _195_ (.Y(_093_),
    .B1(net3),
    .B2(\r2[1] ),
    .A2(net5),
    .A1(\r0[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _196_ (.B(_092_),
    .C(_093_),
    .A(_091_),
    .Y(_094_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _197_ (.B1(_094_),
    .VDD(VPWR),
    .Y(_095_),
    .VSS(VGND),
    .A1(c),
    .A2(net9));
 sg13cmos5l_inv_1 _198_ (.VDD(VPWR),
    .Y(uo_out[0]),
    .A(_095_),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _199_ (.Y(_096_),
    .A(net8),
    .B(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _200_ (.B(net11),
    .C(ui_in[7]),
    .A(net12),
    .Y(_157_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_154_));
 sg13cmos5l_nor3_1 _201_ (.A(pend),
    .B(_073_),
    .C(_096_),
    .Y(_097_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _202_ (.A2(_096_),
    .A1(pend),
    .B1(_097_),
    .X(_006_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _203_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_098_),
    .B(_029_),
    .A(_163_));
 sg13cmos5l_o21ai_1 _204_ (.B1(_055_),
    .VDD(VPWR),
    .Y(_099_),
    .VSS(VGND),
    .A1(_023_),
    .A2(_098_));
 sg13cmos5l_nor2_1 _205_ (.A(pend),
    .B(_099_),
    .Y(_100_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _206_ (.A0(c),
    .A1(_007_),
    .S(_100_),
    .X(_005_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _207_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[6]),
    .A2(_029_),
    .Y(_101_),
    .B1(_022_));
 sg13cmos5l_nand3b_1 _208_ (.B(_101_),
    .C(_169_),
    .Y(_102_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(_030_));
 sg13cmos5l_mux2_1 _209_ (.A0(_071_),
    .A1(\a[0] ),
    .S(_102_),
    .X(_000_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _210_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_174_),
    .B(net1),
    .A(net5));
 sg13cmos5l_a21oi_1 _211_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net9),
    .A2(_157_),
    .Y(_158_),
    .B1(pend));
 sg13cmos5l_a22oi_1 _212_ (.Y(_103_),
    .B1(net1),
    .B2(\pc[7] ),
    .A2(net2),
    .A1(\pc[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _213_ (.Y(_104_),
    .B1(net3),
    .B2(\r2[3] ),
    .A2(net5),
    .A1(\r0[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _214_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_103_),
    .A2(_104_),
    .Y(uo_out[2]),
    .B1(net6));
 sg13cmos5l_a22oi_1 _215_ (.Y(_105_),
    .B1(net1),
    .B2(\pc[8] ),
    .A2(net2),
    .A1(\pc[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _216_ (.Y(_106_),
    .B1(net3),
    .B2(\r2[0] ),
    .A2(net5),
    .A1(\r0[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _217_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_105_),
    .A2(_106_),
    .Y(uo_out[3]),
    .B1(net6));
 sg13cmos5l_a22oi_1 _218_ (.Y(_107_),
    .B1(net1),
    .B2(\a[3] ),
    .A2(_151_),
    .A1(\pc[4] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _219_ (.Y(_108_),
    .B1(net4),
    .B2(\r3[1] ),
    .A2(net5),
    .A1(\r1[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _220_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_107_),
    .A2(_108_),
    .Y(uo_out[4]),
    .B1(net7));
 sg13cmos5l_a22oi_1 _221_ (.Y(_109_),
    .B1(_011_),
    .B2(\a[0] ),
    .A2(net2),
    .A1(\pc[5] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _222_ (.A(net10),
    .B(ui_in[6]),
    .Y(_159_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _223_ (.Y(_110_),
    .B1(net4),
    .B2(\r3[2] ),
    .A2(net5),
    .A1(\r1[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _224_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_109_),
    .A2(_110_),
    .Y(uo_out[5]),
    .B1(net7));
 sg13cmos5l_a22oi_1 _225_ (.Y(_111_),
    .B1(_011_),
    .B2(\a[1] ),
    .A2(_151_),
    .A1(\pc[6] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _226_ (.Y(_112_),
    .B1(net4),
    .B2(\r3[3] ),
    .A2(_171_),
    .A1(\r1[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _227_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_111_),
    .A2(_112_),
    .Y(uo_out[6]),
    .B1(net7));
 sg13cmos5l_a22oi_1 _228_ (.Y(_113_),
    .B1(_011_),
    .B2(\a[2] ),
    .A2(_151_),
    .A1(\pc[7] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _229_ (.Y(_114_),
    .B1(net4),
    .B2(\r3[0] ),
    .A2(_171_),
    .A1(\r1[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _230_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_113_),
    .A2(_114_),
    .Y(uo_out[7]),
    .B1(net7));
 sg13cmos5l_xnor2_1 _231_ (.Y(_175_),
    .A(net6),
    .B(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or4_1 _232_ (.A(pend),
    .B(_159_),
    .C(_164_),
    .D(_082_),
    .X(_115_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _233_ (.B(ui_in[7]),
    .C(_159_),
    .Y(_160_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(net11));
 sg13cmos5l_nand2_1 _234_ (.Y(_116_),
    .A(jt),
    .B(pend),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _235_ (.Y(_117_),
    .A(_115_),
    .B(_116_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _236_ (.B1(\pc[0] ),
    .VDD(VPWR),
    .Y(_118_),
    .VSS(VGND),
    .A1(kp),
    .A2(_152_));
 sg13cmos5l_or3_1 _237_ (.A(\pc[0] ),
    .B(kp),
    .C(_152_),
    .X(_119_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _238_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_118_),
    .A2(_119_),
    .Y(_120_),
    .B1(_117_));
 sg13cmos5l_mux2_1 _239_ (.A0(\pc[0] ),
    .A1(net12),
    .S(net1),
    .X(_121_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _240_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_121_),
    .C1(_115_),
    .B1(_153_),
    .A1(ui_in[0]),
    .Y(_122_),
    .A2(net2));
 sg13cmos5l_o21ai_1 _241_ (.B1(net6),
    .VDD(VPWR),
    .Y(_123_),
    .VSS(VGND),
    .A1(ui_in[0]),
    .A2(_116_));
 sg13cmos5l_nor3_1 _242_ (.A(_120_),
    .B(_122_),
    .C(_123_),
    .Y(_124_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _243_ (.A2(\pc[0] ),
    .A1(net8),
    .B1(_124_),
    .X(\ins[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _244_ (.Y(_161_),
    .A(_157_),
    .B(_160_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _245_ (.A(_149_),
    .B(_118_),
    .Y(_125_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _246_ (.A(_149_),
    .B(_118_),
    .X(_126_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _247_ (.A(_117_),
    .B(_125_),
    .C(_126_),
    .Y(_127_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _248_ (.A(_149_),
    .B(_152_),
    .Y(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _249_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net14),
    .A2(_152_),
    .Y(_129_),
    .B1(_128_));
 sg13cmos5l_nand3_1 _250_ (.B(jt),
    .C(pend),
    .A(net14),
    .Y(_130_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _251_ (.B1(_130_),
    .VDD(VPWR),
    .Y(_131_),
    .VSS(VGND),
    .A1(_115_),
    .A2(_129_));
 sg13cmos5l_nor3_1 _252_ (.A(net8),
    .B(_127_),
    .C(_131_),
    .Y(_132_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _253_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net8),
    .A2(_149_),
    .Y(\ins[1] ),
    .B1(_132_));
 sg13cmos5l_nor3_1 _254_ (.A(_149_),
    .B(_150_),
    .C(_118_),
    .Y(\inc[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _255_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_162_),
    .B(net13),
    .A(net12));
 sg13cmos5l_nor2_1 _256_ (.A(\pc[2] ),
    .B(_125_),
    .Y(_133_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _257_ (.A(_117_),
    .B(\inc[3] ),
    .C(_133_),
    .Y(_134_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _258_ (.Y(_135_),
    .A(\pc[2] ),
    .B(_153_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _259_ (.Y(_136_),
    .A(net13),
    .B(_152_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _260_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_135_),
    .A2(_136_),
    .Y(_137_),
    .B1(_115_));
 sg13cmos5l_nand3_1 _261_ (.B(jt),
    .C(pend),
    .A(net13),
    .Y(_138_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _262_ (.A(net8),
    .B(_134_),
    .C(_137_),
    .Y(_139_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _263_ (.Y(\ins[2] ),
    .B1(_138_),
    .B2(_139_),
    .A2(_150_),
    .A1(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and3_1 _264_ (.X(_140_),
    .A(_158_),
    .B(_161_),
    .C(_162_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _265_ (.Y(_141_),
    .A(_025_),
    .B(_140_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor4_1 _266_ (.A(net10),
    .B(ui_in[6]),
    .C(_156_),
    .D(_162_),
    .Y(_163_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _267_ (.A0(\a[0] ),
    .A1(_071_),
    .S(_167_),
    .X(_142_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _268_ (.A0(_142_),
    .A1(\r0[0] ),
    .S(_141_),
    .X(_001_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _269_ (.B(_024_),
    .C(_140_),
    .Y(_143_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(net14));
 sg13cmos5l_mux2_1 _270_ (.A0(_142_),
    .A1(\r1[0] ),
    .S(_143_),
    .X(_002_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _271_ (.B(_140_),
    .C(net14),
    .Y(_144_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(_024_));
 sg13cmos5l_mux2_1 _272_ (.A0(_142_),
    .A1(\r2[0] ),
    .S(_144_),
    .X(_003_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _273_ (.B(_024_),
    .C(_140_),
    .A(net14),
    .Y(_145_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _274_ (.A0(_142_),
    .A1(\r3[0] ),
    .S(_145_),
    .X(_004_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _275_ (.Y(_164_),
    .A(ui_in[7]),
    .B(_155_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _276_ (.VDD(VPWR),
    .Y(_148_),
    .A(net8),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _277_ (.A2(_164_),
    .A1(_156_),
    .B1(_163_),
    .X(_165_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _278_ (.A(net12),
    .B(_160_),
    .Y(_166_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _279_ (.Y(_167_),
    .A(ui_in[2]),
    .B(_166_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _280_ (.B1(_158_),
    .VDD(VPWR),
    .Y(_168_),
    .VSS(VGND),
    .A1(_161_),
    .A2(_165_));
 sg13cmos5l_nor2b_1 _281_ (.A(_168_),
    .B_N(_167_),
    .Y(_169_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _282_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_152_),
    .A2(_169_),
    .Y(_170_),
    .B1(z));
 sg13cmos5l_nor2b_1 _283_ (.A(\ph[0] ),
    .B_N(\ph[1] ),
    .Y(_171_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _284_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .X(_172_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _285_ (.Y(_010_),
    .B1(net3),
    .B2(net12),
    .A2(net5),
    .A1(net13),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _286_ (.A(_173_),
    .B(\ph[1] ),
    .Y(_011_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _287_ (.VDD(VPWR),
    .Y(_173_),
    .A(\ph[0] ),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _288_ (.Y(_012_),
    .B1(net1),
    .B2(net14),
    .A2(net2),
    .A1(ui_in[0]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _289_ (.Y(_013_),
    .A(_010_),
    .B(_012_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _290_ (.A(ui_in[7]),
    .B(_159_),
    .Y(_014_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _291_ (.A(net11),
    .B(_014_),
    .Y(_015_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _292_ (.A(_164_),
    .B(_015_),
    .X(_016_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _293_ (.A(_013_),
    .B(_016_),
    .X(_017_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _294_ (.A(ui_in[7]),
    .B_N(ui_in[6]),
    .Y(_018_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _295_ (.A(net11),
    .B(ui_in[7]),
    .C(_155_),
    .Y(_019_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _296_ (.Y(_020_),
    .A(net12),
    .B(ui_in[2]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _297_ (.Y(_021_),
    .B(net11),
    .A_N(ui_in[7]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _298_ (.VDD(VPWR),
    .Y(_149_),
    .A(\pc[1] ),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _299_ (.A(_155_),
    .B(_020_),
    .C(_021_),
    .Y(_022_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _300_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_023_),
    .B(_022_),
    .A(_019_));
 sg13cmos5l_mux2_1 _301_ (.A0(net9),
    .A1(ui_in[0]),
    .S(_157_),
    .X(_024_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _302_ (.A(ui_in[1]),
    .B(_024_),
    .Y(_025_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux4_1 _303_ (.S0(ui_in[1]),
    .A0(\r0[0] ),
    .A1(\r2[0] ),
    .A2(\r1[0] ),
    .A3(\r3[0] ),
    .S1(_024_),
    .X(_026_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _304_ (.Y(_027_),
    .A(net12),
    .B(_026_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _305_ (.A(net10),
    .B_N(net11),
    .Y(_028_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _306_ (.A(net10),
    .B(_021_),
    .Y(_029_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _307_ (.A(net12),
    .B(_161_),
    .X(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _308_ (.Y(_031_),
    .B(\a[0] ),
    .A_N(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _309_ (.VDD(VPWR),
    .Y(_150_),
    .A(\pc[2] ),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _310_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net13),
    .A2(_030_),
    .Y(_032_),
    .B1(_023_));
 sg13cmos5l_a221oi_1 _311_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_032_),
    .C1(_029_),
    .B1(_031_),
    .A1(_023_),
    .Y(_033_),
    .A2(_027_));
 sg13cmos5l_xor2_1 _312_ (.B(_013_),
    .A(ui_in[6]),
    .X(_034_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _313_ (.A(_029_),
    .B(_034_),
    .X(_035_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _314_ (.Y(_036_),
    .A(_026_),
    .B(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _315_ (.Y(_037_),
    .A(_031_),
    .B(_036_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _316_ (.A(_033_),
    .B(_035_),
    .C(_037_),
    .Y(_038_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _317_ (.B1(_037_),
    .VDD(VPWR),
    .Y(_039_),
    .VSS(VGND),
    .A1(_033_),
    .A2(_035_));
 sg13cmos5l_nor2b_1 _318_ (.A(_038_),
    .B_N(_039_),
    .Y(_040_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _319_ (.Y(_041_),
    .A(c),
    .B(ui_in[0]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _320_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_151_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _321_ (.A(_030_),
    .B_N(_041_),
    .Y(_042_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _322_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net13),
    .A2(_030_),
    .Y(_043_),
    .B1(_042_));
 sg13cmos5l_o21ai_1 _323_ (.B1(_162_),
    .VDD(VPWR),
    .Y(_044_),
    .VSS(VGND),
    .A1(c),
    .A2(_147_));
 sg13cmos5l_a21oi_1 _324_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_019_),
    .A2(_044_),
    .Y(_045_),
    .B1(_029_));
 sg13cmos5l_o21ai_1 _325_ (.B1(_045_),
    .VDD(VPWR),
    .Y(_046_),
    .VSS(VGND),
    .A1(_023_),
    .A2(_043_));
 sg13cmos5l_a21oi_1 _326_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[6]),
    .A2(_029_),
    .Y(_047_),
    .B1(_153_));
 sg13cmos5l_a22oi_1 _327_ (.Y(_048_),
    .B1(_046_),
    .B2(_047_),
    .A2(_153_),
    .A1(_146_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _328_ (.VDD(VPWR),
    .Y(_049_),
    .A(_048_),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _329_ (.A(net14),
    .B_N(_163_),
    .Y(_050_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _330_ (.Y(_051_),
    .A(_040_),
    .B(_048_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _331_ (.A(net8),
    .B(\ph[0] ),
    .C(\ph[1] ),
    .Y(_152_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _332_ (.B(ui_in[4]),
    .C(_018_),
    .A(net10),
    .Y(_052_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_020_));
 sg13cmos5l_nand2_1 _333_ (.Y(_053_),
    .A(_155_),
    .B(_014_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _334_ (.B1(_052_),
    .VDD(VPWR),
    .Y(_054_),
    .VSS(VGND),
    .A1(_028_),
    .A2(_053_));
 sg13cmos5l_and2_1 _335_ (.A(net6),
    .B(net3),
    .X(_055_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _336_ (.B1(_050_),
    .VDD(VPWR),
    .Y(_056_),
    .VSS(VGND),
    .A1(\a[1] ),
    .A2(_055_));
 sg13cmos5l_a21oi_1 _337_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_041_),
    .A2(_055_),
    .Y(_057_),
    .B1(_056_));
 sg13cmos5l_nor2_1 _338_ (.A(_054_),
    .B(_057_),
    .Y(_058_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _339_ (.B1(_058_),
    .VDD(VPWR),
    .Y(_059_),
    .VSS(VGND),
    .A1(_050_),
    .A2(_051_));
 sg13cmos5l_mux2_1 _340_ (.A0(_013_),
    .A1(_026_),
    .S(_154_),
    .X(_060_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _341_ (.Y(_061_),
    .B(_018_),
    .A_N(_162_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _342_ (.Y(_153_),
    .A(net6),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _343_ (.Y(_062_),
    .A(ui_in[4]),
    .B(_061_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _344_ (.Y(_063_),
    .B1(_062_),
    .B2(net10),
    .A2(_060_),
    .A1(\a[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _345_ (.B1(_063_),
    .VDD(VPWR),
    .Y(_064_),
    .VSS(VGND),
    .A1(\a[0] ),
    .A2(_060_));
 sg13cmos5l_nand3_1 _346_ (.B(ui_in[4]),
    .C(_018_),
    .A(ui_in[3]),
    .Y(_065_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _347_ (.B(\a[0] ),
    .C(_060_),
    .A(ui_in[5]),
    .Y(_066_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_065_));
 sg13cmos5l_nand3_1 _348_ (.B(_064_),
    .C(_066_),
    .A(_054_),
    .Y(_067_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _349_ (.A2(_067_),
    .A1(_059_),
    .B1(_166_),
    .X(_068_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _350_ (.A(ui_in[3]),
    .B(_160_),
    .C(_026_),
    .Y(_069_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _351_ (.A(_016_),
    .B(_069_),
    .Y(_070_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _352_ (.A2(_070_),
    .A1(_068_),
    .B1(_017_),
    .X(_071_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _353_ (.A(ui_in[5]),
    .B(ui_in[6]),
    .X(_154_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _354_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_169_),
    .A2(_071_),
    .Y(_009_),
    .B1(_170_));
 sg13cmos5l_nor3_1 _355_ (.A(ui_in[3]),
    .B(_155_),
    .C(_156_),
    .Y(_072_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _356_ (.VDD(VPWR),
    .Y(_073_),
    .A(_072_),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _357_ (.Y(_074_),
    .B(net11),
    .A_N(z),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _358_ (.Y(_075_),
    .B(z),
    .A_N(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _359_ (.Y(_076_),
    .B1(_074_),
    .B2(_075_),
    .A2(_028_),
    .A1(c),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _360_ (.Y(_077_),
    .B(c),
    .A_N(ui_in[0]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _361_ (.A0(ui_in[0]),
    .A1(ui_in[1]),
    .S(z),
    .X(_078_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _362_ (.Y(_079_),
    .A(_147_),
    .B(_041_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _363_ (.B1(_072_),
    .VDD(VPWR),
    .Y(_080_),
    .VSS(VGND),
    .A1(ui_in[2]),
    .A2(_078_));
 sg13cmos5l_dfrbpq_1 _364_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[1] ),
    .Q(\a[0] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _365_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[2] ),
    .Q(\a[1] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _366_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[3] ),
    .Q(\a[2] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _367_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_000_),
    .Q(\a[3] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _368_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_173_),
    .Q(\ph[0] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _369_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_174_),
    .Q(\ph[1] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _370_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_175_),
    .Q(idle),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _371_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[3] ),
    .Q(\pc[0] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _372_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[4] ),
    .Q(\pc[1] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _373_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[5] ),
    .Q(\pc[2] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _374_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[6] ),
    .Q(\pc[3] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _375_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[7] ),
    .Q(\pc[4] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _376_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[8] ),
    .Q(\pc[5] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _377_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[9] ),
    .Q(\pc[6] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _378_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[10] ),
    .Q(\pc[7] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _379_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[11] ),
    .Q(\pc[8] ),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _380_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[0] ),
    .Q(\pc[9] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _381_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[1] ),
    .Q(\pc[10] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _382_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[2] ),
    .Q(\pc[11] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _383_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[1] ),
    .Q(\r0[0] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _384_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[2] ),
    .Q(\r0[1] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _385_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[3] ),
    .Q(\r0[2] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _386_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_001_),
    .Q(\r0[3] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _387_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[1] ),
    .Q(\r1[0] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _388_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[2] ),
    .Q(\r1[1] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _389_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[3] ),
    .Q(\r1[2] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _390_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_002_),
    .Q(\r1[3] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _391_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[1] ),
    .Q(\r2[0] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _392_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[2] ),
    .Q(\r2[1] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _393_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[3] ),
    .Q(\r2[2] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _394_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_003_),
    .Q(\r2[3] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _395_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[1] ),
    .Q(\r3[0] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _396_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[2] ),
    .Q(\r3[1] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _397_ (.RESET_B(net19),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[3] ),
    .Q(\r3[2] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _398_ (.RESET_B(net20),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_004_),
    .Q(\r3[3] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _399_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\inc[3] ),
    .Q(kp),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _400_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_008_),
    .Q(jt),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _401_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_006_),
    .Q(pend),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _402_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_007_),
    .Q(k),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _403_ (.RESET_B(rst_n),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_009_),
    .Q(z),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _404_ (.RESET_B(net18),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_005_),
    .Q(c),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_buf_4 clkbuf_0_clk (.X(clknet_0_clk),
    .A(clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_0__f_clk (.X(clknet_3_0__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_1__f_clk (.X(clknet_3_1__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_2__f_clk (.X(clknet_3_2__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_3__f_clk (.X(clknet_3_3__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_4__f_clk (.X(clknet_3_4__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_5__f_clk (.X(clknet_3_5__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_6__f_clk (.X(clknet_3_6__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_4 clkbuf_3_7__f_clk (.X(clknet_3_7__leaf_clk),
    .A(clknet_0_clk),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload0 (.VDD(VPWR),
    .A(clknet_3_1__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload1 (.VDD(VPWR),
    .A(clknet_3_2__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload2 (.VDD(VPWR),
    .A(clknet_3_3__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload3 (.VDD(VPWR),
    .A(clknet_3_4__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload4 (.VDD(VPWR),
    .A(clknet_3_5__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload5 (.VDD(VPWR),
    .A(clknet_3_6__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_inv_1 clkload6 (.VDD(VPWR),
    .A(clknet_3_7__leaf_clk),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout1 (.A(_011_),
    .X(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout10 (.A(ui_in[5]),
    .X(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout11 (.A(ui_in[4]),
    .X(net11),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout12 (.A(ui_in[3]),
    .X(net12),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout13 (.A(ui_in[2]),
    .X(net13),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout14 (.A(ui_in[1]),
    .X(net14),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout15 (.A(net17),
    .X(net15),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout16 (.A(net17),
    .X(net16),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout17 (.A(net18),
    .X(net17),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout18 (.A(rst_n),
    .X(net18),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout19 (.A(net20),
    .X(net19),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout2 (.A(_151_),
    .X(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout20 (.A(rst_n),
    .X(net20),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout3 (.A(_172_),
    .X(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout4 (.A(_172_),
    .X(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout5 (.A(_171_),
    .X(net5),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout6 (.A(_148_),
    .X(net6),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout7 (.A(_148_),
    .X(net7),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout8 (.A(idle),
    .X(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout9 (.A(idle),
    .X(net9),
    .VDD(VPWR),
    .VSS(VGND));
endmodule
