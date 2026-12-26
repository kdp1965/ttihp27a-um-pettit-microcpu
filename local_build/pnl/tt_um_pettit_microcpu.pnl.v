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
 sg13cmos5l_fill_1 FILLER_0_101 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_133 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_145 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_151 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_0_35 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_42 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_68 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_0_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_75 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_0_82 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_144 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_10_158 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_49 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_10_51 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_10_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_117 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_11_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_21 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_28 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_54 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_11_56 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_11_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_11_88 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_12_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_23 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_12_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_131 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_13_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_20 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_22 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_13_78 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_80 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_13_84 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_14_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_66 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_14_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_15_131 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_16 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_15_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_15_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_109 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_140 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_1_158 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_165 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_56 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_1_81 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_83 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_1_9 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_11 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_113 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_140 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_154 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_2_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_55 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_2_57 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_2_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_2_99 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_149 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_3_156 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_3_163 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_31 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_43 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_3_60 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_62 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_3_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_3_76 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_150 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_4_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_4_79 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_81 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_4_96 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_145 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_151 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_5_157 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_5_164 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_5_56 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_5_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_132 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_6_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_6_24 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_47 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_6_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_117 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_145 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_152 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_7_159 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_7_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_7_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_148 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_8_155 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_4 FILLER_8_162 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_2 FILLER_8_166 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_8_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_0 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_117 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_decap_8 FILLER_9_160 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_167 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_7 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_fill_1 FILLER_9_81 (.VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _175_ (.VDD(VPWR),
    .Y(_145_),
    .A(net10),
    .VSS(VGND));
 sg13cmos5l_inv_1 _176_ (.VDD(VPWR),
    .Y(_146_),
    .A(ui_in[2]),
    .VSS(VGND));
 sg13cmos5l_inv_1 _177_ (.VDD(VPWR),
    .Y(_154_),
    .A(\pc[1] ),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _178_ (.B1(_077_),
    .VDD(VPWR),
    .Y(_078_),
    .VSS(VGND),
    .A1(_163_),
    .A2(_019_));
 sg13cmos5l_nand2_1 _179_ (.Y(_079_),
    .A(\a[0] ),
    .B(_078_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _180_ (.B(net9),
    .C(_164_),
    .A(net7),
    .Y(_080_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _181_ (.B(_146_),
    .C(_149_),
    .A(ui_in[6]),
    .Y(_081_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _182_ (.Y(_082_),
    .A(net7),
    .B(_081_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _183_ (.B(_079_),
    .C(_080_),
    .A(ui_in[5]),
    .Y(_083_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_082_));
 sg13cmos5l_a21oi_1 _184_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[5]),
    .A2(_080_),
    .Y(_084_),
    .B1(_079_));
 sg13cmos5l_o21ai_1 _185_ (.B1(_073_),
    .VDD(VPWR),
    .Y(_085_),
    .VSS(VGND),
    .A1(\a[0] ),
    .A2(_078_));
 sg13cmos5l_nor2_1 _186_ (.A(_084_),
    .B(_085_),
    .Y(_086_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _187_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_086_),
    .C1(_062_),
    .B1(_083_),
    .A1(_071_),
    .Y(_087_),
    .A2(_076_));
 sg13cmos5l_and2_1 _188_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .X(_155_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _189_ (.B1(_050_),
    .VDD(VPWR),
    .Y(_088_),
    .VSS(VGND),
    .A1(net6),
    .A2(_168_));
 sg13cmos5l_nor2b_1 _190_ (.A(net8),
    .B_N(_088_),
    .Y(_089_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _191_ (.A2(_062_),
    .A1(_019_),
    .B1(_089_),
    .X(_090_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _192_ (.Y(_091_),
    .A(_028_),
    .B(_089_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _193_ (.B1(_091_),
    .VDD(VPWR),
    .Y(_092_),
    .VSS(VGND),
    .A1(_087_),
    .A2(_090_));
 sg13cmos5l_a22oi_1 _194_ (.Y(_005_),
    .B1(_092_),
    .B2(_067_),
    .A2(_068_),
    .A1(_150_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _195_ (.B(_167_),
    .C(_015_),
    .A(_157_),
    .Y(_093_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _196_ (.A(net10),
    .B(ui_in[1]),
    .C(_093_),
    .Y(_094_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _197_ (.A0(\a[0] ),
    .A1(_092_),
    .S(_063_),
    .X(_095_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _198_ (.A0(\r0[0] ),
    .A1(_095_),
    .S(_094_),
    .X(_001_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _199_ (.Y(_156_),
    .A(\ph[0] ),
    .B(\ph[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _200_ (.A(_145_),
    .B(ui_in[1]),
    .C(_093_),
    .Y(_096_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _201_ (.A0(\r1[0] ),
    .A1(_095_),
    .S(_096_),
    .X(_002_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _202_ (.A(net10),
    .B(_147_),
    .C(_093_),
    .Y(_097_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _203_ (.A0(\r2[0] ),
    .A1(_095_),
    .S(_097_),
    .X(_003_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _204_ (.A(_145_),
    .B(_147_),
    .C(_093_),
    .Y(_098_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _205_ (.A0(\r3[0] ),
    .A1(_095_),
    .S(_098_),
    .X(_004_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _206_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_099_),
    .B(_064_),
    .A(_060_));
 sg13cmos5l_nor2_1 _207_ (.A(_153_),
    .B(_038_),
    .Y(_100_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _208_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[2]),
    .A2(_038_),
    .Y(_101_),
    .B1(_100_));
 sg13cmos5l_or2_1 _209_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_102_),
    .B(_101_),
    .A(_099_));
 sg13cmos5l_nor2_1 _210_ (.A(pend),
    .B(net5),
    .Y(_157_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _211_ (.B1(\pc[0] ),
    .VDD(VPWR),
    .Y(_103_),
    .VSS(VGND),
    .A1(kp),
    .A2(_038_));
 sg13cmos5l_nor2_1 _212_ (.A(_154_),
    .B(_103_),
    .Y(_104_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _213_ (.A(_153_),
    .B(_154_),
    .C(_103_),
    .Y(\inc[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _214_ (.Y(_105_),
    .A(_153_),
    .B(_104_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _215_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_099_),
    .A2(_105_),
    .Y(_106_),
    .B1(_158_));
 sg13cmos5l_nor2b_1 _216_ (.A(net5),
    .B_N(pend),
    .Y(_107_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _217_ (.B1(_107_),
    .VDD(VPWR),
    .Y(_108_),
    .VSS(VGND),
    .A1(_146_),
    .A2(_148_));
 sg13cmos5l_a21oi_1 _218_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_148_),
    .A2(_105_),
    .Y(_109_),
    .B1(_108_));
 sg13cmos5l_a221oi_1 _219_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_106_),
    .C1(_109_),
    .B1(_102_),
    .A1(net5),
    .Y(\ins[2] ),
    .A2(_153_));
 sg13cmos5l_nand4_1 _220_ (.B(ui_in[2]),
    .C(net9),
    .A(net7),
    .Y(_110_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_164_));
 sg13cmos5l_inv_1 _221_ (.VDD(VPWR),
    .Y(_158_),
    .A(_157_),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _222_ (.B(_040_),
    .C(_067_),
    .A(_016_),
    .Y(_111_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_110_));
 sg13cmos5l_mux2_1 _223_ (.A0(_092_),
    .A1(\a[0] ),
    .S(_111_),
    .X(_000_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _224_ (.Y(_112_),
    .B1(net3),
    .B2(\r0[2] ),
    .A2(net4),
    .A1(\r2[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _225_ (.Y(_113_),
    .B1(net2),
    .B2(\pc[0] ),
    .A2(net1),
    .A1(\pc[5] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _226_ (.Y(uo_out[0]),
    .A(_112_),
    .B(_113_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _227_ (.Y(_114_),
    .B1(net2),
    .B2(\pc[1] ),
    .A2(net1),
    .A1(\pc[6] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _228_ (.Y(_115_),
    .B1(net3),
    .B2(\r0[3] ),
    .A2(net4),
    .A1(\r2[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _229_ (.Y(uo_out[1]),
    .A(_114_),
    .B(_115_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _230_ (.Y(_116_),
    .B1(net1),
    .B2(\pc[7] ),
    .A2(net4),
    .A1(\r2[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _231_ (.Y(_117_),
    .B1(net2),
    .B2(\pc[2] ),
    .A2(net3),
    .A1(\r0[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _232_ (.A(net5),
    .B(_156_),
    .Y(_159_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _233_ (.Y(uo_out[2]),
    .A(_116_),
    .B(_117_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _234_ (.Y(_118_),
    .B1(net2),
    .B2(\pc[3] ),
    .A2(net3),
    .A1(\r0[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _235_ (.Y(_119_),
    .B1(net1),
    .B2(\pc[8] ),
    .A2(net4),
    .A1(\r2[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _236_ (.Y(uo_out[3]),
    .A(_118_),
    .B(_119_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _237_ (.Y(_120_),
    .B1(net2),
    .B2(\pc[4] ),
    .A2(net4),
    .A1(\r3[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _238_ (.Y(_121_),
    .B1(net1),
    .B2(\a[3] ),
    .A2(net3),
    .A1(\r1[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _239_ (.Y(uo_out[4]),
    .A(_120_),
    .B(_121_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _240_ (.Y(_122_),
    .B1(net1),
    .B2(\a[0] ),
    .A2(net4),
    .A1(\r3[2] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _241_ (.Y(_123_),
    .B1(net2),
    .B2(\pc[5] ),
    .A2(net3),
    .A1(\r1[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _242_ (.Y(uo_out[5]),
    .A(_122_),
    .B(_123_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _243_ (.Y(_160_),
    .A(net4),
    .B(_157_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _244_ (.Y(_124_),
    .B1(_027_),
    .B2(\pc[6] ),
    .A2(_155_),
    .A1(\r3[3] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _245_ (.Y(_125_),
    .B1(_026_),
    .B2(\a[1] ),
    .A2(net3),
    .A1(\r1[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _246_ (.Y(uo_out[6]),
    .A(_124_),
    .B(_125_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _247_ (.Y(_126_),
    .B1(_027_),
    .B2(\pc[7] ),
    .A2(_025_),
    .A1(\r1[1] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a22oi_1 _248_ (.Y(_127_),
    .B1(_026_),
    .B2(\a[2] ),
    .A2(_155_),
    .A1(\r3[0] ),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _249_ (.Y(uo_out[7]),
    .A(_126_),
    .B(_127_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _250_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_173_),
    .B(net1),
    .A(net3));
 sg13cmos5l_xnor2_1 _251_ (.Y(_174_),
    .A(_151_),
    .B(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or3_1 _252_ (.A(\pc[0] ),
    .B(kp),
    .C(_038_),
    .X(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _253_ (.Y(_129_),
    .A(_103_),
    .B(_128_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _254_ (.Y(_161_),
    .A(ui_in[2]),
    .B(ui_in[3]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _255_ (.Y(_130_),
    .A(_151_),
    .B(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _256_ (.A0(net9),
    .A1(\pc[0] ),
    .S(_130_),
    .X(_131_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _257_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_131_),
    .C1(_099_),
    .B1(_039_),
    .A1(net10),
    .Y(_132_),
    .A2(net2));
 sg13cmos5l_a21o_1 _258_ (.A2(_129_),
    .A1(_099_),
    .B1(_132_),
    .X(_133_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _259_ (.A(net10),
    .B(_148_),
    .Y(_134_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _260_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_148_),
    .A2(_129_),
    .Y(_135_),
    .B1(_134_));
 sg13cmos5l_a22oi_1 _261_ (.Y(_136_),
    .B1(_107_),
    .B2(_135_),
    .A2(\pc[0] ),
    .A1(net5),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _262_ (.B1(_136_),
    .VDD(VPWR),
    .Y(\ins[0] ),
    .VSS(VGND),
    .A1(_158_),
    .A2(_133_));
 sg13cmos5l_nand2_1 _263_ (.Y(_137_),
    .A(ui_in[1]),
    .B(_038_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _264_ (.B1(_137_),
    .VDD(VPWR),
    .Y(_138_),
    .VSS(VGND),
    .A1(_154_),
    .A2(_038_));
 sg13cmos5l_nand2_1 _265_ (.Y(_162_),
    .A(net7),
    .B(_161_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _266_ (.Y(_139_),
    .A(_154_),
    .B(_103_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _267_ (.Y(_140_),
    .A(_099_),
    .B(_139_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _268_ (.B1(_140_),
    .VDD(VPWR),
    .Y(_141_),
    .VSS(VGND),
    .A1(_099_),
    .A2(_138_));
 sg13cmos5l_o21ai_1 _269_ (.B1(_107_),
    .VDD(VPWR),
    .Y(_142_),
    .VSS(VGND),
    .A1(ui_in[1]),
    .A2(_148_));
 sg13cmos5l_a21oi_1 _270_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_148_),
    .A2(_139_),
    .Y(_143_),
    .B1(_142_));
 sg13cmos5l_a21oi_1 _271_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net5),
    .A2(\pc[1] ),
    .Y(_144_),
    .B1(_143_));
 sg13cmos5l_o21ai_1 _272_ (.B1(_144_),
    .VDD(VPWR),
    .Y(\ins[1] ),
    .VSS(VGND),
    .A1(_158_),
    .A2(_141_));
 sg13cmos5l_nand2_1 _273_ (.Y(_163_),
    .A(ui_in[6]),
    .B(ui_in[5]),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _274_ (.VDD(VPWR),
    .Y(_147_),
    .A(ui_in[1]),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _275_ (.A(net6),
    .B(_163_),
    .Y(_164_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _276_ (.B(ui_in[5]),
    .C(ui_in[6]),
    .Y(_165_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(net6));
 sg13cmos5l_a21oi_1 _277_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(net7),
    .A2(_161_),
    .Y(_166_),
    .B1(_165_));
 sg13cmos5l_or2_1 _278_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_167_),
    .B(net9),
    .A(ui_in[2]));
 sg13cmos5l_or2_1 _279_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_168_),
    .B(ui_in[5]),
    .A(ui_in[6]));
 sg13cmos5l_nand2_1 _280_ (.Y(_169_),
    .A(net7),
    .B(net6),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _281_ (.A(_167_),
    .B(_168_),
    .C(_169_),
    .Y(_170_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2b_1 _282_ (.A(ui_in[5]),
    .B_N(net8),
    .Y(_171_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _283_ (.A(_149_),
    .B(_171_),
    .X(_010_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _284_ (.VDD(VPWR),
    .Y(_011_),
    .A(_010_),
    .VSS(VGND));
 sg13cmos5l_inv_1 _285_ (.VDD(VPWR),
    .Y(_148_),
    .A(jt),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _286_ (.A(_166_),
    .B(_170_),
    .C(_010_),
    .Y(_012_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _287_ (.A(_160_),
    .B(_012_),
    .Y(_013_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _288_ (.Y(_014_),
    .B(net6),
    .A_N(net7),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _289_ (.A(_168_),
    .B(_014_),
    .Y(_015_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or3_1 _290_ (.A(_152_),
    .B(_168_),
    .C(_014_),
    .X(_016_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _291_ (.Y(_017_),
    .A(\a[0] ),
    .B(_016_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux4_1 _292_ (.S0(net10),
    .A0(\r0[0] ),
    .A1(\r1[0] ),
    .A2(\r2[0] ),
    .A3(\r3[0] ),
    .S1(ui_in[1]),
    .X(_018_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _293_ (.VDD(VPWR),
    .Y(_019_),
    .A(_018_),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _294_ (.B1(_017_),
    .VDD(VPWR),
    .Y(_020_),
    .VSS(VGND),
    .A1(_016_),
    .A2(_019_));
 sg13cmos5l_xnor2_1 _295_ (.Y(_021_),
    .A(net9),
    .B(_018_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _296_ (.VDD(VPWR),
    .Y(_149_),
    .A(net6),
    .VSS(VGND));
 sg13cmos5l_nor4_1 _297_ (.A(_146_),
    .B(_152_),
    .C(_168_),
    .D(_014_),
    .Y(_022_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _298_ (.A(_166_),
    .B(_022_),
    .Y(_023_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _299_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_017_),
    .C1(_010_),
    .B1(_023_),
    .A1(_166_),
    .Y(_024_),
    .A2(_021_));
 sg13cmos5l_nor2b_1 _300_ (.A(\ph[0] ),
    .B_N(\ph[1] ),
    .Y(_025_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _301_ (.A(_172_),
    .B(\ph[1] ),
    .Y(_026_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _302_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_027_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux4_1 _303_ (.S0(\ph[1] ),
    .A0(net10),
    .A1(ui_in[2]),
    .A2(ui_in[1]),
    .A3(net9),
    .S1(\ph[0] ),
    .X(_028_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_xnor2_1 _304_ (.Y(_029_),
    .A(ui_in[6]),
    .B(_028_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _305_ (.A(_011_),
    .B(_029_),
    .Y(_030_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _306_ (.B1(_020_),
    .VDD(VPWR),
    .Y(_031_),
    .VSS(VGND),
    .A1(_024_),
    .A2(_030_));
 sg13cmos5l_inv_1 _307_ (.VDD(VPWR),
    .Y(_150_),
    .A(z),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _308_ (.Y(_032_),
    .A(c),
    .B(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _309_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_032_),
    .C1(_022_),
    .B1(_016_),
    .A1(_162_),
    .Y(_033_),
    .A2(_164_));
 sg13cmos5l_nand2b_1 _310_ (.Y(_034_),
    .B(ui_in[2]),
    .A_N(c),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _311_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_167_),
    .A2(_034_),
    .Y(_035_),
    .B1(net7));
 sg13cmos5l_nor2b_1 _312_ (.A(_035_),
    .B_N(_166_),
    .Y(_036_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _313_ (.B1(_011_),
    .VDD(VPWR),
    .Y(_037_),
    .VSS(VGND),
    .A1(_033_),
    .A2(_036_));
 sg13cmos5l_nor3_1 _314_ (.A(\ph[0] ),
    .B(net5),
    .C(\ph[1] ),
    .Y(_038_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _315_ (.Y(_039_),
    .A(_151_),
    .B(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _316_ (.Y(_040_),
    .A(ui_in[6]),
    .B(_010_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _317_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(ui_in[6]),
    .A2(_010_),
    .Y(_041_),
    .B1(_039_));
 sg13cmos5l_inv_1 _318_ (.VDD(VPWR),
    .Y(_172_),
    .A(\ph[0] ),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _319_ (.A(k),
    .B(_038_),
    .Y(_042_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _320_ (.A2(_041_),
    .A1(_037_),
    .B1(_042_),
    .X(_043_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _321_ (.A(_147_),
    .B(_170_),
    .X(_044_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _322_ (.A(_020_),
    .B(_024_),
    .C(_030_),
    .Y(_045_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or3_1 _323_ (.A(_020_),
    .B(_024_),
    .C(_030_),
    .X(_046_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a221oi_1 _324_ (.VDD(VPWR),
    .VSS(VGND),
    .B2(_039_),
    .C1(_045_),
    .B1(_044_),
    .A1(_031_),
    .Y(_047_),
    .A2(_043_));
 sg13cmos5l_nand3_1 _325_ (.B(_039_),
    .C(_044_),
    .A(k),
    .Y(_048_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2b_1 _326_ (.Y(_008_),
    .B(_048_),
    .A_N(_047_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_mux2_1 _327_ (.A0(c),
    .A1(_008_),
    .S(_013_),
    .X(_009_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _328_ (.B1(pend),
    .VDD(VPWR),
    .Y(_049_),
    .VSS(VGND),
    .A1(net5),
    .A2(_156_));
 sg13cmos5l_inv_1 _329_ (.VDD(VPWR),
    .Y(_151_),
    .A(idle),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _330_ (.B(ui_in[5]),
    .C(net6),
    .A(ui_in[6]),
    .Y(_050_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_or2_1 _331_ (.VSS(VGND),
    .VDD(VPWR),
    .X(_051_),
    .B(_169_),
    .A(_163_));
 sg13cmos5l_o21ai_1 _332_ (.B1(_049_),
    .VDD(VPWR),
    .Y(_007_),
    .VSS(VGND),
    .A1(_160_),
    .A2(_051_));
 sg13cmos5l_o21ai_1 _333_ (.B1(ui_in[5]),
    .VDD(VPWR),
    .Y(_052_),
    .VSS(VGND),
    .A1(_147_),
    .A2(_051_));
 sg13cmos5l_o21ai_1 _334_ (.B1(net8),
    .VDD(VPWR),
    .Y(_053_),
    .VSS(VGND),
    .A1(ui_in[0]),
    .A2(_050_));
 sg13cmos5l_nor2b_1 _335_ (.A(_053_),
    .B_N(_052_),
    .Y(_054_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_and2_1 _336_ (.A(c),
    .B(_054_),
    .X(_055_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _337_ (.A(_146_),
    .B(_051_),
    .Y(_056_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _338_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_150_),
    .A2(_053_),
    .Y(_057_),
    .B1(_056_));
 sg13cmos5l_o21ai_1 _339_ (.B1(_057_),
    .VDD(VPWR),
    .Y(_058_),
    .VSS(VGND),
    .A1(_150_),
    .A2(_052_));
 sg13cmos5l_inv_1 _340_ (.VDD(VPWR),
    .Y(_152_),
    .A(net9),
    .VSS(VGND));
 sg13cmos5l_nand4_1 _341_ (.B(_145_),
    .C(_147_),
    .A(c),
    .Y(_059_),
    .VDD(VPWR),
    .VSS(VGND),
    .D(_056_));
 sg13cmos5l_o21ai_1 _342_ (.B1(_059_),
    .VDD(VPWR),
    .Y(_060_),
    .VSS(VGND),
    .A1(_055_),
    .A2(_058_));
 sg13cmos5l_nor2_1 _343_ (.A(jt),
    .B(_157_),
    .Y(_061_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _344_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_157_),
    .A2(_060_),
    .Y(_006_),
    .B1(_061_));
 sg13cmos5l_nor3_1 _345_ (.A(net9),
    .B(_168_),
    .C(_014_),
    .Y(_062_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _346_ (.Y(_063_),
    .A(ui_in[2]),
    .B(_062_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _347_ (.B(_163_),
    .C(_168_),
    .A(net6),
    .Y(_064_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21oi_1 _348_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_169_),
    .A2(_064_),
    .Y(_065_),
    .B1(_170_));
 sg13cmos5l_nand2_1 _349_ (.Y(_066_),
    .A(_157_),
    .B(_063_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor2_1 _350_ (.A(_065_),
    .B(_066_),
    .Y(_067_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_inv_1 _351_ (.VDD(VPWR),
    .Y(_153_),
    .A(\pc[2] ),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _352_ (.Y(_068_),
    .A(_038_),
    .B(_067_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3_1 _353_ (.B(_043_),
    .C(_046_),
    .A(_031_),
    .Y(_069_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_a21o_1 _354_ (.A2(_046_),
    .A1(_031_),
    .B1(_043_),
    .X(_070_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand3b_1 _355_ (.B(_069_),
    .C(_070_),
    .Y(_071_),
    .VDD(VPWR),
    .VSS(VGND),
    .A_N(_044_));
 sg13cmos5l_a22oi_1 _356_ (.Y(_072_),
    .B1(_163_),
    .B2(_168_),
    .A2(_161_),
    .A1(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nor3_1 _357_ (.A(ui_in[7]),
    .B(_171_),
    .C(_072_),
    .Y(_073_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_nand2_1 _358_ (.Y(_074_),
    .A(_159_),
    .B(_032_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_o21ai_1 _359_ (.B1(_074_),
    .VDD(VPWR),
    .Y(_075_),
    .VSS(VGND),
    .A1(\a[1] ),
    .A2(_159_));
 sg13cmos5l_a21oi_1 _360_ (.VSS(VGND),
    .VDD(VPWR),
    .A1(_044_),
    .A2(_075_),
    .Y(_076_),
    .B1(_073_));
 sg13cmos5l_nand2_1 _361_ (.Y(_077_),
    .A(_163_),
    .B(_028_),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_dfrbpq_1 _362_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[10] ),
    .Q(\pc[7] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _363_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[11] ),
    .Q(\pc[8] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _364_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[0] ),
    .Q(\pc[9] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _365_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[1] ),
    .Q(\pc[10] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _366_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\ins[2] ),
    .Q(\pc[11] ),
    .CLK(clknet_3_2__leaf_clk));
 sg13cmos5l_dfrbpq_1 _367_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[1] ),
    .Q(\r0[0] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _368_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[2] ),
    .Q(\r0[1] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _369_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r0[3] ),
    .Q(\r0[2] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _370_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_001_),
    .Q(\r0[3] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _371_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[1] ),
    .Q(\r1[0] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _372_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[2] ),
    .Q(\r1[1] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _373_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r1[3] ),
    .Q(\r1[2] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _374_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_002_),
    .Q(\r1[3] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _375_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[1] ),
    .Q(\r2[0] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _376_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[2] ),
    .Q(\r2[1] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _377_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r2[3] ),
    .Q(\r2[2] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _378_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_003_),
    .Q(\r2[3] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _379_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[1] ),
    .Q(\r3[0] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _380_ (.RESET_B(net15),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[2] ),
    .Q(\r3[1] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _381_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\r3[3] ),
    .Q(\r3[2] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _382_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_004_),
    .Q(\r3[3] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _383_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\inc[3] ),
    .Q(kp),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _384_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_006_),
    .Q(jt),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _385_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_007_),
    .Q(pend),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _386_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_008_),
    .Q(k),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _387_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_005_),
    .Q(z),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _388_ (.RESET_B(net13),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_009_),
    .Q(c),
    .CLK(clknet_3_0__leaf_clk));
 sg13cmos5l_dfrbpq_1 _389_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[1] ),
    .Q(\a[0] ),
    .CLK(clknet_3_4__leaf_clk));
 sg13cmos5l_dfrbpq_1 _390_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[2] ),
    .Q(\a[1] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _391_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\a[3] ),
    .Q(\a[2] ),
    .CLK(clknet_3_7__leaf_clk));
 sg13cmos5l_dfrbpq_1 _392_ (.RESET_B(net17),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_000_),
    .Q(\a[3] ),
    .CLK(clknet_3_5__leaf_clk));
 sg13cmos5l_dfrbpq_1 _393_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_172_),
    .Q(\ph[0] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _394_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_173_),
    .Q(\ph[1] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _395_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(_174_),
    .Q(idle),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _396_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[3] ),
    .Q(\pc[0] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _397_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[4] ),
    .Q(\pc[1] ),
    .CLK(clknet_3_6__leaf_clk));
 sg13cmos5l_dfrbpq_1 _398_ (.RESET_B(net14),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[5] ),
    .Q(\pc[2] ),
    .CLK(clknet_3_1__leaf_clk));
 sg13cmos5l_dfrbpq_1 _399_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[6] ),
    .Q(\pc[3] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _400_ (.RESET_B(net12),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[7] ),
    .Q(\pc[4] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _401_ (.RESET_B(net16),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[8] ),
    .Q(\pc[5] ),
    .CLK(clknet_3_3__leaf_clk));
 sg13cmos5l_dfrbpq_1 _402_ (.RESET_B(net11),
    .VSS(VGND),
    .VDD(VPWR),
    .D(\pc[9] ),
    .Q(\pc[6] ),
    .CLK(clknet_3_2__leaf_clk));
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
 sg13cmos5l_buf_1 fanout1 (.A(_026_),
    .X(net1),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout10 (.A(ui_in[0]),
    .X(net10),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout11 (.A(net13),
    .X(net11),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout12 (.A(net13),
    .X(net12),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout13 (.A(rst_n),
    .X(net13),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout14 (.A(net16),
    .X(net14),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout15 (.A(net16),
    .X(net15),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout16 (.A(net17),
    .X(net16),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout17 (.A(rst_n),
    .X(net17),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout2 (.A(_027_),
    .X(net2),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout3 (.A(_025_),
    .X(net3),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout4 (.A(_155_),
    .X(net4),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout5 (.A(idle),
    .X(net5),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout6 (.A(ui_in[7]),
    .X(net6),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout7 (.A(ui_in[4]),
    .X(net7),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout8 (.A(ui_in[4]),
    .X(net8),
    .VDD(VPWR),
    .VSS(VGND));
 sg13cmos5l_buf_1 fanout9 (.A(ui_in[3]),
    .X(net9),
    .VDD(VPWR),
    .VSS(VGND));
endmodule
