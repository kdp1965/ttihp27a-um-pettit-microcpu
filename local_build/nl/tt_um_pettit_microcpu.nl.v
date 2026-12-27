module tt_um_pettit_microcpu (clk,
    rst_n,
    ui_in,
    uo_out);
 input clk;
 input rst_n;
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
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire clk_regs;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire \a[0] ;
 wire \a[1] ;
 wire \a[2] ;
 wire \a[3] ;
 wire \a_next[3] ;
 wire c;
 wire c_next;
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
 wire z_next;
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
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire clknet_leaf_0_clk;
 wire clknet_leaf_1_clk;
 wire clknet_leaf_2_clk;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire clknet_0_clk_regs;
 wire clknet_3_0__leaf_clk_regs;
 wire clknet_3_1__leaf_clk_regs;
 wire clknet_3_2__leaf_clk_regs;
 wire clknet_3_3__leaf_clk_regs;
 wire clknet_3_4__leaf_clk_regs;
 wire clknet_3_5__leaf_clk_regs;
 wire clknet_3_6__leaf_clk_regs;
 wire clknet_3_7__leaf_clk_regs;
 wire delaynet_0_clk;
 wire delaynet_1_clk;
 wire delaynet_2_clk;
 wire delaynet_3_clk;
 wire delaynet_4_clk;

 sg13cmos5l_fill_1 FILLER_0_100 ();
 sg13cmos5l_fill_1 FILLER_0_118 ();
 sg13cmos5l_fill_2 FILLER_0_139 ();
 sg13cmos5l_decap_4 FILLER_0_37 ();
 sg13cmos5l_decap_4 FILLER_0_75 ();
 sg13cmos5l_decap_4 FILLER_0_83 ();
 sg13cmos5l_fill_2 FILLER_0_98 ();
 sg13cmos5l_fill_1 FILLER_10_113 ();
 sg13cmos5l_fill_2 FILLER_10_118 ();
 sg13cmos5l_fill_1 FILLER_10_120 ();
 sg13cmos5l_fill_1 FILLER_10_172 ();
 sg13cmos5l_fill_1 FILLER_10_34 ();
 sg13cmos5l_fill_2 FILLER_10_5 ();
 sg13cmos5l_fill_1 FILLER_10_67 ();
 sg13cmos5l_fill_2 FILLER_11_159 ();
 sg13cmos5l_fill_2 FILLER_11_170 ();
 sg13cmos5l_fill_1 FILLER_11_172 ();
 sg13cmos5l_fill_2 FILLER_11_37 ();
 sg13cmos5l_fill_2 FILLER_12_146 ();
 sg13cmos5l_fill_1 FILLER_12_148 ();
 sg13cmos5l_fill_2 FILLER_12_167 ();
 sg13cmos5l_fill_1 FILLER_12_60 ();
 sg13cmos5l_fill_2 FILLER_13_161 ();
 sg13cmos5l_fill_1 FILLER_13_91 ();
 sg13cmos5l_fill_2 FILLER_14_118 ();
 sg13cmos5l_fill_1 FILLER_14_120 ();
 sg13cmos5l_fill_2 FILLER_14_32 ();
 sg13cmos5l_fill_2 FILLER_14_96 ();
 sg13cmos5l_fill_2 FILLER_15_103 ();
 sg13cmos5l_fill_1 FILLER_15_105 ();
 sg13cmos5l_decap_8 FILLER_15_16 ();
 sg13cmos5l_fill_1 FILLER_15_163 ();
 sg13cmos5l_fill_1 FILLER_15_172 ();
 sg13cmos5l_fill_2 FILLER_15_23 ();
 sg13cmos5l_fill_1 FILLER_15_25 ();
 sg13cmos5l_fill_2 FILLER_15_5 ();
 sg13cmos5l_fill_1 FILLER_15_7 ();
 sg13cmos5l_fill_1 FILLER_1_135 ();
 sg13cmos5l_fill_1 FILLER_1_164 ();
 sg13cmos5l_fill_1 FILLER_1_41 ();
 sg13cmos5l_fill_2 FILLER_1_5 ();
 sg13cmos5l_fill_2 FILLER_1_90 ();
 sg13cmos5l_fill_1 FILLER_1_92 ();
 sg13cmos5l_fill_1 FILLER_2_124 ();
 sg13cmos5l_fill_2 FILLER_2_171 ();
 sg13cmos5l_fill_2 FILLER_2_41 ();
 sg13cmos5l_fill_2 FILLER_2_55 ();
 sg13cmos5l_fill_1 FILLER_2_66 ();
 sg13cmos5l_fill_2 FILLER_3_42 ();
 sg13cmos5l_fill_1 FILLER_3_44 ();
 sg13cmos5l_fill_2 FILLER_3_50 ();
 sg13cmos5l_fill_1 FILLER_3_65 ();
 sg13cmos5l_fill_1 FILLER_3_80 ();
 sg13cmos5l_fill_2 FILLER_4_105 ();
 sg13cmos5l_fill_1 FILLER_4_107 ();
 sg13cmos5l_fill_2 FILLER_4_149 ();
 sg13cmos5l_fill_2 FILLER_4_157 ();
 sg13cmos5l_fill_1 FILLER_4_172 ();
 sg13cmos5l_fill_1 FILLER_4_45 ();
 sg13cmos5l_fill_1 FILLER_4_5 ();
 sg13cmos5l_fill_2 FILLER_5_170 ();
 sg13cmos5l_fill_1 FILLER_5_172 ();
 sg13cmos5l_fill_1 FILLER_5_57 ();
 sg13cmos5l_fill_1 FILLER_5_90 ();
 sg13cmos5l_fill_1 FILLER_6_10 ();
 sg13cmos5l_fill_1 FILLER_6_155 ();
 sg13cmos5l_fill_1 FILLER_6_172 ();
 sg13cmos5l_fill_2 FILLER_6_36 ();
 sg13cmos5l_fill_1 FILLER_6_86 ();
 sg13cmos5l_fill_1 FILLER_7_104 ();
 sg13cmos5l_fill_2 FILLER_7_116 ();
 sg13cmos5l_fill_1 FILLER_7_32 ();
 sg13cmos5l_fill_1 FILLER_7_75 ();
 sg13cmos5l_fill_2 FILLER_8_14 ();
 sg13cmos5l_fill_1 FILLER_8_141 ();
 sg13cmos5l_fill_1 FILLER_8_16 ();
 sg13cmos5l_fill_1 FILLER_8_76 ();
 sg13cmos5l_fill_2 FILLER_8_82 ();
 sg13cmos5l_fill_1 FILLER_8_84 ();
 sg13cmos5l_fill_1 FILLER_9_36 ();
 sg13cmos5l_fill_1 FILLER_9_42 ();
 sg13cmos5l_fill_2 FILLER_9_56 ();
 sg13cmos5l_fill_2 FILLER_9_89 ();
 sg13cmos5l_fill_1 FILLER_9_91 ();
 sg13cmos5l_inv_1 _209_ (.Y(_179_),
    .A(net10));
 sg13cmos5l_inv_1 _210_ (.Y(_180_),
    .A(ui_in[6]));
 sg13cmos5l_inv_1 _211_ (.Y(_188_),
    .A(\pc[7] ));
 sg13cmos5l_nor2_1 _212_ (.A(_073_),
    .B(_074_),
    .Y(_075_));
 sg13cmos5l_nor2_1 _213_ (.A(net10),
    .B(_068_),
    .Y(_076_));
 sg13cmos5l_nor3_1 _214_ (.A(_072_),
    .B(_075_),
    .C(_076_),
    .Y(\ins[2] ));
 sg13cmos5l_nand3b_1 _215_ (.B(_184_),
    .C(_036_),
    .Y(_077_),
    .A_N(_051_));
 sg13cmos5l_o21ai_1 _216_ (.B1(_077_),
    .Y(_005_),
    .A1(_184_),
    .A2(_036_));
 sg13cmos5l_nand3_1 _217_ (.B(_013_),
    .C(_060_),
    .A(_184_),
    .Y(_078_));
 sg13cmos5l_o21ai_1 _218_ (.B1(jt),
    .Y(_079_),
    .A1(\ph[0] ),
    .A2(\ph[1] ));
 sg13cmos5l_mux2_1 _219_ (.A0(\r0[1] ),
    .A1(\r2[1] ),
    .S(net11),
    .X(_080_));
 sg13cmos5l_mux2_1 _220_ (.A0(\r0[2] ),
    .A1(\r2[2] ),
    .S(net11),
    .X(_081_));
 sg13cmos5l_mux2_1 _221_ (.A0(\r0[3] ),
    .A1(\r2[3] ),
    .S(net12),
    .X(_082_));
 sg13cmos5l_inv_1 _222_ (.Y(_189_),
    .A(\pc[3] ));
 sg13cmos5l_nor4_1 _223_ (.A(_179_),
    .B(_024_),
    .C(_081_),
    .D(_082_),
    .Y(_083_));
 sg13cmos5l_nand4_1 _224_ (.B(_024_),
    .C(_081_),
    .A(_179_),
    .Y(_084_),
    .D(_082_));
 sg13cmos5l_and2_1 _225_ (.A(_080_),
    .B(_084_),
    .X(_085_));
 sg13cmos5l_o21ai_1 _226_ (.B1(net6),
    .Y(_086_),
    .A1(_080_),
    .A2(_083_));
 sg13cmos5l_o21ai_1 _227_ (.B1(_079_),
    .Y(_087_),
    .A1(_085_),
    .A2(_086_));
 sg13cmos5l_nor2_1 _228_ (.A(net7),
    .B(_013_),
    .Y(_088_));
 sg13cmos5l_xnor2_1 _229_ (.Y(_089_),
    .A(_179_),
    .B(_025_));
 sg13cmos5l_nand3_1 _230_ (.B(_088_),
    .C(_089_),
    .A(_087_),
    .Y(_090_));
 sg13cmos5l_nand3_1 _231_ (.B(_078_),
    .C(_090_),
    .A(_068_),
    .Y(_004_));
 sg13cmos5l_or3_1 _232_ (.A(\pc[0] ),
    .B(kp),
    .C(net5),
    .X(_091_));
 sg13cmos5l_inv_1 _233_ (.Y(_190_),
    .A(\pc[2] ));
 sg13cmos5l_nand2_1 _234_ (.Y(_092_),
    .A(_047_),
    .B(_091_));
 sg13cmos5l_nor2_1 _235_ (.A(_181_),
    .B(_034_),
    .Y(_093_));
 sg13cmos5l_a221oi_1 _236_ (.B2(net13),
    .C1(_093_),
    .B1(net6),
    .A1(\pc[0] ),
    .Y(_094_),
    .A2(\ph[1] ));
 sg13cmos5l_mux2_1 _237_ (.A0(_094_),
    .A1(_092_),
    .S(_062_),
    .X(_095_));
 sg13cmos5l_nor2_1 _238_ (.A(net13),
    .B(_068_),
    .Y(_096_));
 sg13cmos5l_a221oi_1 _239_ (.B2(_184_),
    .C1(_096_),
    .B1(_095_),
    .A1(_067_),
    .Y(\ins[0] ),
    .A2(_092_));
 sg13cmos5l_o21ai_1 _240_ (.B1(net8),
    .Y(_097_),
    .A1(net9),
    .A2(_061_));
 sg13cmos5l_nand2_1 _241_ (.Y(_098_),
    .A(_195_),
    .B(_013_));
 sg13cmos5l_nor3_1 _242_ (.A(ui_in[3]),
    .B(_194_),
    .C(_011_),
    .Y(_099_));
 sg13cmos5l_inv_1 _243_ (.Y(_100_),
    .A(_099_));
 sg13cmos5l_inv_1 _244_ (.Y(_191_),
    .A(\pc[1] ));
 sg13cmos5l_nand2_1 _245_ (.Y(_101_),
    .A(net10),
    .B(_099_));
 sg13cmos5l_a21oi_1 _246_ (.A1(net10),
    .A2(_099_),
    .Y(_102_),
    .B1(net7));
 sg13cmos5l_o21ai_1 _247_ (.B1(_102_),
    .Y(_103_),
    .A1(_097_),
    .A2(_098_));
 sg13cmos5l_nand2_1 _248_ (.Y(_104_),
    .A(z),
    .B(_103_));
 sg13cmos5l_nor2_1 _249_ (.A(_042_),
    .B(_044_),
    .Y(_105_));
 sg13cmos5l_xnor2_1 _250_ (.Y(_106_),
    .A(_023_),
    .B(_105_));
 sg13cmos5l_a21oi_1 _251_ (.A1(ui_in[6]),
    .A2(net9),
    .Y(_107_),
    .B1(net8));
 sg13cmos5l_nand2_1 _252_ (.Y(_108_),
    .A(_061_),
    .B(_107_));
 sg13cmos5l_o21ai_1 _253_ (.B1(_108_),
    .Y(_109_),
    .A1(_203_),
    .A2(_204_));
 sg13cmos5l_nand2_1 _254_ (.Y(_110_),
    .A(\a[1] ),
    .B(net3));
 sg13cmos5l_nor2_1 _255_ (.A(net10),
    .B(ui_in[3]),
    .Y(_192_));
 sg13cmos5l_o21ai_1 _256_ (.B1(_110_),
    .Y(_111_),
    .A1(_015_),
    .A2(net3));
 sg13cmos5l_a21oi_1 _257_ (.A1(_196_),
    .A2(_111_),
    .Y(_112_),
    .B1(_109_));
 sg13cmos5l_o21ai_1 _258_ (.B1(_112_),
    .Y(_113_),
    .A1(_196_),
    .A2(_106_));
 sg13cmos5l_mux2_1 _259_ (.A0(_039_),
    .A1(_026_),
    .S(_199_),
    .X(_114_));
 sg13cmos5l_nand2_1 _260_ (.Y(_115_),
    .A(\a[0] ),
    .B(_114_));
 sg13cmos5l_nor3_1 _261_ (.A(net10),
    .B(ui_in[3]),
    .C(_203_),
    .Y(_116_));
 sg13cmos5l_a21oi_1 _262_ (.A1(_183_),
    .A2(ui_in[5]),
    .Y(_117_),
    .B1(_116_));
 sg13cmos5l_o21ai_1 _263_ (.B1(_117_),
    .Y(_118_),
    .A1(\a[0] ),
    .A2(_114_));
 sg13cmos5l_nor2b_1 _264_ (.A(_118_),
    .B_N(_115_),
    .Y(_119_));
 sg13cmos5l_o21ai_1 _265_ (.B1(ui_in[5]),
    .Y(_120_),
    .A1(_181_),
    .A2(_203_));
 sg13cmos5l_nor2_1 _266_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_193_));
 sg13cmos5l_o21ai_1 _267_ (.B1(_109_),
    .Y(_121_),
    .A1(_115_),
    .A2(_120_));
 sg13cmos5l_or2_1 _268_ (.X(_122_),
    .B(_121_),
    .A(_119_));
 sg13cmos5l_a21oi_1 _269_ (.A1(_113_),
    .A2(_122_),
    .Y(_123_),
    .B1(_099_));
 sg13cmos5l_a22oi_1 _270_ (.Y(_124_),
    .B1(_010_),
    .B2(_199_),
    .A2(_200_),
    .A1(_193_));
 sg13cmos5l_o21ai_1 _271_ (.B1(_124_),
    .Y(_125_),
    .A1(_026_),
    .A2(_100_));
 sg13cmos5l_a21o_1 _272_ (.A2(_038_),
    .A1(_035_),
    .B1(_124_),
    .X(_126_));
 sg13cmos5l_o21ai_1 _273_ (.B1(_126_),
    .Y(_127_),
    .A1(_123_),
    .A2(_125_));
 sg13cmos5l_xor2_1 _274_ (.B(_087_),
    .A(_025_),
    .X(_128_));
 sg13cmos5l_nand2b_1 _275_ (.Y(_129_),
    .B(_128_),
    .A_N(_013_));
 sg13cmos5l_o21ai_1 _276_ (.B1(_129_),
    .Y(_130_),
    .A1(z),
    .A2(net6));
 sg13cmos5l_or2_1 _277_ (.X(_194_),
    .B(ui_in[5]),
    .A(ui_in[6]));
 sg13cmos5l_or2_1 _278_ (.X(_131_),
    .B(_130_),
    .A(_103_));
 sg13cmos5l_o21ai_1 _279_ (.B1(_104_),
    .Y(z_next),
    .A1(_127_),
    .A2(_131_));
 sg13cmos5l_and2_1 _280_ (.A(\r3[0] ),
    .B(net4),
    .X(_132_));
 sg13cmos5l_a221oi_1 _281_ (.B2(z_next),
    .C1(_132_),
    .B1(_036_),
    .A1(_207_),
    .Y(_133_),
    .A2(\r1[1] ));
 sg13cmos5l_a21oi_1 _282_ (.A1(_186_),
    .A2(net1),
    .Y(_134_),
    .B1(clknet_leaf_0_clk));
 sg13cmos5l_o21ai_1 _283_ (.B1(_134_),
    .Y(_135_),
    .A1(\a[2] ),
    .A2(net2));
 sg13cmos5l_o21ai_1 _284_ (.B1(_135_),
    .Y(uo_out[5]),
    .A1(net24),
    .A2(_133_));
 sg13cmos5l_and3_1 _285_ (.X(_136_),
    .A(_195_),
    .B(_008_),
    .C(_018_));
 sg13cmos5l_nor3_1 _286_ (.A(net7),
    .B(net3),
    .C(_136_),
    .Y(_137_));
 sg13cmos5l_mux2_1 _287_ (.A0(c),
    .A1(_006_),
    .S(_137_),
    .X(c_next));
 sg13cmos5l_nand4_1 _288_ (.B(net8),
    .C(_192_),
    .A(net9),
    .Y(_195_),
    .D(_193_));
 sg13cmos5l_and2_1 _289_ (.A(\r3[3] ),
    .B(net4),
    .X(_138_));
 sg13cmos5l_a221oi_1 _290_ (.B2(c_next),
    .C1(_138_),
    .B1(_036_),
    .A1(_207_),
    .Y(_139_),
    .A2(\r1[0] ));
 sg13cmos5l_a21oi_1 _291_ (.A1(_187_),
    .A2(net2),
    .Y(_140_),
    .B1(clknet_leaf_0_clk));
 sg13cmos5l_o21ai_1 _292_ (.B1(_140_),
    .Y(_141_),
    .A1(\a[1] ),
    .A2(net2));
 sg13cmos5l_o21ai_1 _293_ (.B1(_141_),
    .Y(uo_out[4]),
    .A1(net23),
    .A2(_139_));
 sg13cmos5l_nor2_1 _294_ (.A(\r1[3] ),
    .B(net4),
    .Y(_142_));
 sg13cmos5l_o21ai_1 _295_ (.B1(clknet_leaf_0_clk),
    .Y(_143_),
    .A1(\r3[2] ),
    .A2(_034_));
 sg13cmos5l_o21ai_1 _296_ (.B1(_014_),
    .Y(_144_),
    .A1(_180_),
    .A2(_018_));
 sg13cmos5l_nor3_1 _297_ (.A(_206_),
    .B(_103_),
    .C(_144_),
    .Y(_145_));
 sg13cmos5l_mux2_1 _298_ (.A0(\a[0] ),
    .A1(_127_),
    .S(_145_),
    .X(\a_next[3] ));
 sg13cmos5l_nor2_1 _299_ (.A(net11),
    .B(_195_),
    .Y(_196_));
 sg13cmos5l_a21oi_1 _300_ (.A1(_188_),
    .A2(net1),
    .Y(_146_),
    .B1(clknet_leaf_0_clk));
 sg13cmos5l_o21ai_1 _301_ (.B1(_146_),
    .Y(_147_),
    .A1(net1),
    .A2(\a_next[3] ));
 sg13cmos5l_o21ai_1 _302_ (.B1(_147_),
    .Y(uo_out[7]),
    .A1(_142_),
    .A2(_143_));
 sg13cmos5l_nand2_1 _303_ (.Y(_148_),
    .A(\r3[1] ),
    .B(net4));
 sg13cmos5l_a21oi_1 _304_ (.A1(\r1[2] ),
    .A2(_034_),
    .Y(_149_),
    .B1(net22));
 sg13cmos5l_and2_1 _305_ (.A(\a[3] ),
    .B(_036_),
    .X(_150_));
 sg13cmos5l_a21oi_1 _306_ (.A1(\pc[6] ),
    .A2(net2),
    .Y(_151_),
    .B1(_150_));
 sg13cmos5l_a22oi_1 _307_ (.Y(uo_out[6]),
    .B1(_151_),
    .B2(net21),
    .A2(_149_),
    .A1(_148_));
 sg13cmos5l_nor2_1 _308_ (.A(\r0[3] ),
    .B(net4),
    .Y(_152_));
 sg13cmos5l_o21ai_1 _309_ (.B1(clknet_leaf_1_clk),
    .Y(_153_),
    .A1(\r2[2] ),
    .A2(_034_));
 sg13cmos5l_nand2b_1 _310_ (.Y(_197_),
    .B(_182_),
    .A_N(_195_));
 sg13cmos5l_a21oi_1 _311_ (.A1(_189_),
    .A2(net2),
    .Y(_154_),
    .B1(clknet_leaf_2_clk));
 sg13cmos5l_o21ai_1 _312_ (.B1(_154_),
    .Y(_155_),
    .A1(net1),
    .A2(\ins[2] ));
 sg13cmos5l_o21ai_1 _313_ (.B1(_155_),
    .Y(uo_out[3]),
    .A1(_152_),
    .A2(_153_));
 sg13cmos5l_nor2_1 _314_ (.A(\r0[2] ),
    .B(net4),
    .Y(_156_));
 sg13cmos5l_o21ai_1 _315_ (.B1(clknet_leaf_1_clk),
    .Y(_157_),
    .A1(\r2[1] ),
    .A2(_034_));
 sg13cmos5l_a21oi_1 _316_ (.A1(_190_),
    .A2(net1),
    .Y(_158_),
    .B1(clknet_leaf_2_clk));
 sg13cmos5l_o21ai_1 _317_ (.B1(_158_),
    .Y(_159_),
    .A1(net1),
    .A2(\ins[1] ));
 sg13cmos5l_o21ai_1 _318_ (.B1(_159_),
    .Y(uo_out[2]),
    .A1(_156_),
    .A2(_157_));
 sg13cmos5l_nor2_1 _319_ (.A(\r0[1] ),
    .B(_033_),
    .Y(_160_));
 sg13cmos5l_o21ai_1 _320_ (.B1(clknet_leaf_1_clk),
    .Y(_161_),
    .A1(\r2[0] ),
    .A2(_034_));
 sg13cmos5l_inv_1 _321_ (.Y(_181_),
    .A(ui_in[3]));
 sg13cmos5l_nor2_1 _322_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_198_));
 sg13cmos5l_a21oi_1 _323_ (.A1(_191_),
    .A2(net1),
    .Y(_162_),
    .B1(clknet_leaf_2_clk));
 sg13cmos5l_o21ai_1 _324_ (.B1(_162_),
    .Y(_163_),
    .A1(net1),
    .A2(\ins[0] ));
 sg13cmos5l_o21ai_1 _325_ (.B1(_163_),
    .Y(uo_out[1]),
    .A1(_160_),
    .A2(_161_));
 sg13cmos5l_nand2_1 _326_ (.Y(_164_),
    .A(\pc[11] ),
    .B(_036_));
 sg13cmos5l_a21oi_1 _327_ (.A1(\pc[0] ),
    .A2(net2),
    .Y(_165_),
    .B1(clknet_leaf_1_clk));
 sg13cmos5l_nand2_1 _328_ (.Y(_166_),
    .A(\r2[3] ),
    .B(net4));
 sg13cmos5l_a21oi_1 _329_ (.A1(\r0[0] ),
    .A2(_034_),
    .Y(_167_),
    .B1(net20));
 sg13cmos5l_a22oi_1 _330_ (.Y(uo_out[0]),
    .B1(_166_),
    .B2(_167_),
    .A2(_165_),
    .A1(_164_));
 sg13cmos5l_a21oi_1 _331_ (.A1(_014_),
    .A2(_101_),
    .Y(_168_),
    .B1(net7));
 sg13cmos5l_nor2b_1 _332_ (.A(net13),
    .B_N(_168_),
    .Y(_169_));
 sg13cmos5l_and2_1 _333_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .X(_199_));
 sg13cmos5l_and2_1 _334_ (.A(_182_),
    .B(_169_),
    .X(_170_));
 sg13cmos5l_mux2_1 _335_ (.A0(\a[0] ),
    .A1(_127_),
    .S(_101_),
    .X(_171_));
 sg13cmos5l_mux2_1 _336_ (.A0(\r0[0] ),
    .A1(_171_),
    .S(_170_),
    .X(_000_));
 sg13cmos5l_nand3_1 _337_ (.B(net13),
    .C(_168_),
    .A(_182_),
    .Y(_172_));
 sg13cmos5l_nor3_1 _338_ (.A(net11),
    .B(pend),
    .C(_013_),
    .Y(_173_));
 sg13cmos5l_mux2_1 _339_ (.A0(\r1[0] ),
    .A1(_128_),
    .S(_173_),
    .X(_174_));
 sg13cmos5l_mux2_1 _340_ (.A0(_171_),
    .A1(_174_),
    .S(_172_),
    .X(_001_));
 sg13cmos5l_nand2_1 _341_ (.Y(_175_),
    .A(net12),
    .B(_169_));
 sg13cmos5l_mux2_1 _342_ (.A0(_171_),
    .A1(\r2[0] ),
    .S(_175_),
    .X(_002_));
 sg13cmos5l_nand3_1 _343_ (.B(net13),
    .C(_168_),
    .A(net12),
    .Y(_176_));
 sg13cmos5l_nor2_1 _344_ (.A(net9),
    .B(net8),
    .Y(_200_));
 sg13cmos5l_nand2_1 _345_ (.Y(_177_),
    .A(net11),
    .B(_088_));
 sg13cmos5l_mux2_1 _346_ (.A0(_128_),
    .A1(\r3[0] ),
    .S(_177_),
    .X(_178_));
 sg13cmos5l_mux2_1 _347_ (.A0(_171_),
    .A1(_178_),
    .S(_176_),
    .X(_003_));
 sg13cmos5l_nand2b_1 _348_ (.Y(_208_),
    .B(_034_),
    .A_N(_032_));
 sg13cmos5l_and2_1 _349_ (.A(_199_),
    .B(_200_),
    .X(_201_));
 sg13cmos5l_nand2_1 _350_ (.Y(_202_),
    .A(_199_),
    .B(_200_));
 sg13cmos5l_nand3b_1 _351_ (.B(_199_),
    .C(net9),
    .Y(_203_),
    .A_N(net8));
 sg13cmos5l_nor2_1 _352_ (.A(_179_),
    .B(_181_),
    .Y(_204_));
 sg13cmos5l_nand2_1 _353_ (.Y(_205_),
    .A(ui_in[2]),
    .B(ui_in[3]));
 sg13cmos5l_nor2_1 _354_ (.A(_203_),
    .B(_205_),
    .Y(_206_));
 sg13cmos5l_o21ai_1 _355_ (.B1(_202_),
    .Y(_007_),
    .A1(_203_),
    .A2(_205_));
 sg13cmos5l_inv_1 _356_ (.Y(_182_),
    .A(net11));
 sg13cmos5l_inv_1 _357_ (.Y(_008_),
    .A(_007_));
 sg13cmos5l_nand4_1 _358_ (.B(net9),
    .C(ui_in[5]),
    .A(ui_in[6]),
    .Y(_009_),
    .D(net8));
 sg13cmos5l_nor2b_1 _359_ (.A(net9),
    .B_N(net8),
    .Y(_010_));
 sg13cmos5l_nand2b_1 _360_ (.Y(_011_),
    .B(ui_in[7]),
    .A_N(ui_in[4]));
 sg13cmos5l_o21ai_1 _361_ (.B1(_009_),
    .Y(_012_),
    .A1(_194_),
    .A2(_011_));
 sg13cmos5l_or2_1 _362_ (.X(_013_),
    .B(_009_),
    .A(_181_));
 sg13cmos5l_nand2_1 _363_ (.Y(_014_),
    .A(ui_in[3]),
    .B(_012_));
 sg13cmos5l_nand2_1 _364_ (.Y(_015_),
    .A(net13),
    .B(c));
 sg13cmos5l_mux2_1 _365_ (.A0(net10),
    .A1(_015_),
    .S(_014_),
    .X(_016_));
 sg13cmos5l_nor3_1 _366_ (.A(_183_),
    .B(ui_in[5]),
    .C(ui_in[7]),
    .Y(_017_));
 sg13cmos5l_inv_1 _367_ (.Y(_183_),
    .A(ui_in[4]));
 sg13cmos5l_inv_1 _368_ (.Y(_018_),
    .A(_017_));
 sg13cmos5l_nand2b_1 _369_ (.Y(_019_),
    .B(net10),
    .A_N(c));
 sg13cmos5l_nand2b_1 _370_ (.Y(_020_),
    .B(_019_),
    .A_N(_192_));
 sg13cmos5l_a221oi_1 _371_ (.B2(_201_),
    .C1(_017_),
    .B1(_020_),
    .A1(_008_),
    .Y(_021_),
    .A2(_016_));
 sg13cmos5l_a21o_1 _372_ (.A2(_017_),
    .A1(ui_in[6]),
    .B1(_021_),
    .X(_022_));
 sg13cmos5l_mux2_1 _373_ (.A0(k),
    .A1(_022_),
    .S(net5),
    .X(_023_));
 sg13cmos5l_mux2_1 _374_ (.A0(\r0[0] ),
    .A1(\r2[0] ),
    .S(net12),
    .X(_024_));
 sg13cmos5l_mux2_1 _375_ (.A0(\r1[0] ),
    .A1(\r3[0] ),
    .S(net12),
    .X(_025_));
 sg13cmos5l_mux2_1 _376_ (.A0(_024_),
    .A1(_025_),
    .S(net13),
    .X(_026_));
 sg13cmos5l_mux2_1 _377_ (.A0(_026_),
    .A1(\a[0] ),
    .S(_014_),
    .X(_027_));
 sg13cmos5l_inv_1 _378_ (.Y(_184_),
    .A(net7));
 sg13cmos5l_xnor2_1 _379_ (.Y(_028_),
    .A(ui_in[3]),
    .B(_026_));
 sg13cmos5l_and2_1 _380_ (.A(_007_),
    .B(_028_),
    .X(_029_));
 sg13cmos5l_a221oi_1 _381_ (.B2(\a[0] ),
    .C1(_007_),
    .B1(_014_),
    .A1(_204_),
    .Y(_030_),
    .A2(_012_));
 sg13cmos5l_o21ai_1 _382_ (.B1(_018_),
    .Y(_031_),
    .A1(_029_),
    .A2(_030_));
 sg13cmos5l_nor2b_1 _383_ (.A(\ph[0] ),
    .B_N(\ph[1] ),
    .Y(_032_));
 sg13cmos5l_nor2b_1 _384_ (.A(\ph[1] ),
    .B_N(\ph[0] ),
    .Y(_033_));
 sg13cmos5l_nand2b_1 _385_ (.Y(_034_),
    .B(\ph[0] ),
    .A_N(\ph[1] ));
 sg13cmos5l_a22oi_1 _386_ (.Y(_035_),
    .B1(net4),
    .B2(net12),
    .A2(_032_),
    .A1(ui_in[2]));
 sg13cmos5l_and2_1 _387_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .X(_036_));
 sg13cmos5l_nand2_1 _388_ (.Y(_037_),
    .A(\ph[0] ),
    .B(\ph[1] ));
 sg13cmos5l_inv_1 _389_ (.Y(_207_),
    .A(\ph[0] ));
 sg13cmos5l_a22oi_1 _390_ (.Y(_038_),
    .B1(_036_),
    .B2(ui_in[3]),
    .A2(net6),
    .A1(ui_in[0]));
 sg13cmos5l_nand2_1 _391_ (.Y(_039_),
    .A(_035_),
    .B(_038_));
 sg13cmos5l_xnor2_1 _392_ (.Y(_040_),
    .A(ui_in[6]),
    .B(_039_));
 sg13cmos5l_nand2_1 _393_ (.Y(_041_),
    .A(_017_),
    .B(_040_));
 sg13cmos5l_and3_1 _394_ (.X(_042_),
    .A(_027_),
    .B(_031_),
    .C(_041_));
 sg13cmos5l_a21oi_1 _395_ (.A1(_197_),
    .A2(_023_),
    .Y(_043_),
    .B1(_042_));
 sg13cmos5l_a21oi_1 _396_ (.A1(_031_),
    .A2(_041_),
    .Y(_044_),
    .B1(_027_));
 sg13cmos5l_nor2_1 _397_ (.A(_197_),
    .B(net5),
    .Y(_045_));
 sg13cmos5l_nor3_1 _398_ (.A(_043_),
    .B(_044_),
    .C(_045_),
    .Y(_046_));
 sg13cmos5l_a21o_1 _399_ (.A2(_045_),
    .A1(k),
    .B1(_046_),
    .X(_006_));
 sg13cmos5l_inv_1 _400__20 (.Y(net20),
    .A(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_inv_1 _400__21 (.Y(net21),
    .A(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_inv_1 _400__22 (.Y(net22),
    .A(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_inv_1 _400__23 (.Y(net23),
    .A(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_inv_1 _400__24 (.Y(net24),
    .A(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_o21ai_1 _401_ (.B1(\pc[0] ),
    .Y(_047_),
    .A1(kp),
    .A2(net5));
 sg13cmos5l_nor2_1 _402_ (.A(_191_),
    .B(_047_),
    .Y(_048_));
 sg13cmos5l_xnor2_1 _403_ (.Y(_049_),
    .A(_191_),
    .B(_047_));
 sg13cmos5l_inv_1 _404_ (.Y(_050_),
    .A(_049_));
 sg13cmos5l_nand2b_1 _405_ (.Y(_051_),
    .B(_181_),
    .A_N(_009_));
 sg13cmos5l_o21ai_1 _406_ (.B1(net9),
    .Y(_052_),
    .A1(net13),
    .A2(_051_));
 sg13cmos5l_or2_1 _407_ (.X(_053_),
    .B(_051_),
    .A(_179_));
 sg13cmos5l_o21ai_1 _408_ (.B1(ui_in[5]),
    .Y(_054_),
    .A1(_182_),
    .A2(_051_));
 sg13cmos5l_o21ai_1 _409_ (.B1(_053_),
    .Y(_055_),
    .A1(z),
    .A2(_052_));
 sg13cmos5l_a21oi_1 _410_ (.A1(z),
    .A2(_054_),
    .Y(_056_),
    .B1(_055_));
 sg13cmos5l_inv_1 _411_ (.Y(_186_),
    .A(\pc[5] ));
 sg13cmos5l_a21oi_1 _412_ (.A1(c),
    .A2(_052_),
    .Y(_057_),
    .B1(_053_));
 sg13cmos5l_nand2_1 _413_ (.Y(_058_),
    .A(c),
    .B(_054_));
 sg13cmos5l_a21oi_1 _414_ (.A1(_052_),
    .A2(_053_),
    .Y(_059_),
    .B1(_058_));
 sg13cmos5l_or3_1 _415_ (.A(_056_),
    .B(_057_),
    .C(_059_),
    .X(_060_));
 sg13cmos5l_nor2_1 _416_ (.A(_193_),
    .B(_199_),
    .Y(_061_));
 sg13cmos5l_nand3_1 _417_ (.B(_060_),
    .C(_061_),
    .A(net8),
    .Y(_062_));
 sg13cmos5l_nor2_1 _418_ (.A(_191_),
    .B(net5),
    .Y(_063_));
 sg13cmos5l_a21oi_1 _419_ (.A1(net11),
    .A2(net5),
    .Y(_064_),
    .B1(_063_));
 sg13cmos5l_a21oi_1 _420_ (.A1(_050_),
    .A2(_062_),
    .Y(_065_),
    .B1(net7));
 sg13cmos5l_o21ai_1 _421_ (.B1(_065_),
    .Y(_066_),
    .A1(_062_),
    .A2(_064_));
 sg13cmos5l_inv_1 _422_ (.Y(_187_),
    .A(\pc[4] ));
 sg13cmos5l_nor2_1 _423_ (.A(jt),
    .B(_184_),
    .Y(_067_));
 sg13cmos5l_nand2_1 _424_ (.Y(_068_),
    .A(jt),
    .B(net7));
 sg13cmos5l_o21ai_1 _425_ (.B1(_066_),
    .Y(_069_),
    .A1(net11),
    .A2(_068_));
 sg13cmos5l_a21oi_1 _426_ (.A1(_049_),
    .A2(_067_),
    .Y(\ins[1] ),
    .B1(_069_));
 sg13cmos5l_nor2_1 _427_ (.A(\pc[2] ),
    .B(net5),
    .Y(_070_));
 sg13cmos5l_a21oi_1 _428_ (.A1(_179_),
    .A2(net5),
    .Y(_071_),
    .B1(_070_));
 sg13cmos5l_nor3_1 _429_ (.A(pend),
    .B(_062_),
    .C(_071_),
    .Y(_072_));
 sg13cmos5l_nor3_1 _430_ (.A(_190_),
    .B(_191_),
    .C(_047_),
    .Y(\inc[3] ));
 sg13cmos5l_xnor2_1 _431_ (.Y(_073_),
    .A(_190_),
    .B(_048_));
 sg13cmos5l_o21ai_1 _432_ (.B1(_068_),
    .Y(_074_),
    .A1(net7),
    .A2(_062_));
 sg13cmos5l_dfrbpq_1 _433_ (.RESET_B(net19),
    .D(\a[1] ),
    .Q(\a[0] ),
    .CLK(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _434_ (.RESET_B(net17),
    .D(\a[2] ),
    .Q(\a[1] ),
    .CLK(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _435_ (.RESET_B(net15),
    .D(\a[3] ),
    .Q(\a[2] ),
    .CLK(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _436_ (.RESET_B(net15),
    .D(\a_next[3] ),
    .Q(\a[3] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _437_ (.RESET_B(net16),
    .D(c_next),
    .Q(c),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _438_ (.RESET_B(net16),
    .D(z_next),
    .Q(z),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _439_ (.RESET_B(net17),
    .D(\r0[1] ),
    .Q(\r0[0] ),
    .CLK(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _440_ (.RESET_B(net17),
    .D(\r0[2] ),
    .Q(\r0[1] ),
    .CLK(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _441_ (.RESET_B(net17),
    .D(\r0[3] ),
    .Q(\r0[2] ),
    .CLK(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _442_ (.RESET_B(net17),
    .D(_000_),
    .Q(\r0[3] ),
    .CLK(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _443_ (.RESET_B(net17),
    .D(\r1[1] ),
    .Q(\r1[0] ),
    .CLK(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _444_ (.RESET_B(net18),
    .D(\r1[2] ),
    .Q(\r1[1] ),
    .CLK(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _445_ (.RESET_B(net18),
    .D(\r1[3] ),
    .Q(\r1[2] ),
    .CLK(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _446_ (.RESET_B(net17),
    .D(_001_),
    .Q(\r1[3] ),
    .CLK(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _447_ (.RESET_B(net19),
    .D(\r2[1] ),
    .Q(\r2[0] ),
    .CLK(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _448_ (.RESET_B(net19),
    .D(\r2[2] ),
    .Q(\r2[1] ),
    .CLK(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _449_ (.RESET_B(net19),
    .D(\r2[3] ),
    .Q(\r2[2] ),
    .CLK(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _450_ (.RESET_B(net19),
    .D(_002_),
    .Q(\r2[3] ),
    .CLK(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _451_ (.RESET_B(net18),
    .D(\r3[1] ),
    .Q(\r3[0] ),
    .CLK(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _452_ (.RESET_B(net18),
    .D(\r3[2] ),
    .Q(\r3[1] ),
    .CLK(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _453_ (.RESET_B(net18),
    .D(\r3[3] ),
    .Q(\r3[2] ),
    .CLK(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _454_ (.RESET_B(net17),
    .D(_003_),
    .Q(\r3[3] ),
    .CLK(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _455_ (.RESET_B(net14),
    .D(\inc[3] ),
    .Q(kp),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _456_ (.RESET_B(net15),
    .D(_207_),
    .Q(\ph[0] ),
    .CLK(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _457_ (.RESET_B(net15),
    .D(_208_),
    .Q(\ph[1] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _458_ (.RESET_B(net15),
    .D(\pc[3] ),
    .Q(\pc[0] ),
    .CLK(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _459_ (.RESET_B(net14),
    .D(\pc[4] ),
    .Q(\pc[1] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _460_ (.RESET_B(net14),
    .D(\pc[5] ),
    .Q(\pc[2] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _461_ (.RESET_B(net14),
    .D(\pc[6] ),
    .Q(\pc[3] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _462_ (.RESET_B(net16),
    .D(\pc[7] ),
    .Q(\pc[4] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _463_ (.RESET_B(net14),
    .D(\pc[8] ),
    .Q(\pc[5] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _464_ (.RESET_B(net14),
    .D(\pc[9] ),
    .Q(\pc[6] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _465_ (.RESET_B(net14),
    .D(\pc[10] ),
    .Q(\pc[7] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _466_ (.RESET_B(net14),
    .D(\pc[11] ),
    .Q(\pc[8] ),
    .CLK(clknet_3_1__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _467_ (.RESET_B(net15),
    .D(\ins[0] ),
    .Q(\pc[9] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _468_ (.RESET_B(net15),
    .D(\ins[1] ),
    .Q(\pc[10] ),
    .CLK(clknet_3_2__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _469_ (.RESET_B(net16),
    .D(\ins[2] ),
    .Q(\pc[11] ),
    .CLK(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _470_ (.RESET_B(net16),
    .D(_005_),
    .Q(pend),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _471_ (.RESET_B(net16),
    .D(_004_),
    .Q(jt),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_dfrbpq_1 _472_ (.RESET_B(net16),
    .D(_006_),
    .Q(k),
    .CLK(clknet_3_0__leaf_clk_regs));
 sg13cmos5l_buf_4 clkbuf_0_clk (.X(clknet_0_clk),
    .A(delaynet_4_clk));
 sg13cmos5l_buf_4 clkbuf_0_clk_regs (.X(clknet_0_clk_regs),
    .A(clk_regs));
 sg13cmos5l_buf_4 clkbuf_1_0__f_clk (.X(clknet_1_0__leaf_clk),
    .A(clknet_0_clk));
 sg13cmos5l_buf_4 clkbuf_1_1__f_clk (.X(clknet_1_1__leaf_clk),
    .A(clknet_0_clk));
 sg13cmos5l_buf_4 clkbuf_3_0__f_clk_regs (.X(clknet_3_0__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_1__f_clk_regs (.X(clknet_3_1__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_2__f_clk_regs (.X(clknet_3_2__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_3__f_clk_regs (.X(clknet_3_3__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_4__f_clk_regs (.X(clknet_3_4__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_5__f_clk_regs (.X(clknet_3_5__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_6__f_clk_regs (.X(clknet_3_6__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_3_7__f_clk_regs (.X(clknet_3_7__leaf_clk_regs),
    .A(clknet_0_clk_regs));
 sg13cmos5l_buf_4 clkbuf_leaf_0_clk (.X(clknet_leaf_0_clk),
    .A(clknet_1_0__leaf_clk));
 sg13cmos5l_buf_4 clkbuf_leaf_1_clk (.X(clknet_leaf_1_clk),
    .A(clknet_1_1__leaf_clk));
 sg13cmos5l_buf_4 clkbuf_leaf_2_clk (.X(clknet_leaf_2_clk),
    .A(clknet_1_0__leaf_clk));
 sg13cmos5l_buf_4 clkbuf_regs_0_clk (.X(clk_regs),
    .A(clk));
 sg13cmos5l_buf_4 clkload0 (.A(clknet_1_1__leaf_clk));
 sg13cmos5l_inv_1 clkload1 (.A(clknet_leaf_2_clk));
 sg13cmos5l_inv_1 clkload2 (.A(clknet_3_3__leaf_clk_regs));
 sg13cmos5l_inv_1 clkload3 (.A(clknet_3_4__leaf_clk_regs));
 sg13cmos5l_inv_1 clkload4 (.A(clknet_3_5__leaf_clk_regs));
 sg13cmos5l_inv_1 clkload5 (.A(clknet_3_6__leaf_clk_regs));
 sg13cmos5l_inv_1 clkload6 (.A(clknet_3_7__leaf_clk_regs));
 sg13cmos5l_buf_2 delaybuf_0_clk (.A(clk),
    .X(delaynet_0_clk));
 sg13cmos5l_buf_4 delaybuf_1_clk (.X(delaynet_1_clk),
    .A(delaynet_0_clk));
 sg13cmos5l_buf_2 delaybuf_2_clk (.A(delaynet_1_clk),
    .X(delaynet_2_clk));
 sg13cmos5l_buf_2 delaybuf_3_clk (.A(delaynet_2_clk),
    .X(delaynet_3_clk));
 sg13cmos5l_buf_2 delaybuf_4_clk (.A(delaynet_3_clk),
    .X(delaynet_4_clk));
 sg13cmos5l_buf_1 fanout1 (.A(net3),
    .X(net1));
 sg13cmos5l_buf_1 fanout10 (.A(ui_in[2]),
    .X(net10));
 sg13cmos5l_buf_1 fanout11 (.A(ui_in[1]),
    .X(net11));
 sg13cmos5l_buf_1 fanout12 (.A(ui_in[1]),
    .X(net12));
 sg13cmos5l_buf_1 fanout13 (.A(ui_in[0]),
    .X(net13));
 sg13cmos5l_buf_1 fanout14 (.A(net15),
    .X(net14));
 sg13cmos5l_buf_1 fanout15 (.A(net16),
    .X(net15));
 sg13cmos5l_buf_1 fanout16 (.A(rst_n),
    .X(net16));
 sg13cmos5l_buf_1 fanout17 (.A(net19),
    .X(net17));
 sg13cmos5l_buf_1 fanout18 (.A(net19),
    .X(net18));
 sg13cmos5l_buf_1 fanout19 (.A(rst_n),
    .X(net19));
 sg13cmos5l_buf_1 fanout2 (.A(net3),
    .X(net2));
 sg13cmos5l_buf_1 fanout3 (.A(_037_),
    .X(net3));
 sg13cmos5l_buf_1 fanout4 (.A(_033_),
    .X(net4));
 sg13cmos5l_buf_1 fanout5 (.A(_198_),
    .X(net5));
 sg13cmos5l_buf_1 fanout6 (.A(_198_),
    .X(net6));
 sg13cmos5l_buf_1 fanout7 (.A(pend),
    .X(net7));
 sg13cmos5l_buf_1 fanout8 (.A(ui_in[7]),
    .X(net8));
 sg13cmos5l_buf_1 fanout9 (.A(ui_in[4]),
    .X(net9));
endmodule
