#ifndef PACC_Tracker_acc_h_
#define PACC_Tracker_acc_h_
#ifndef PACC_Tracker_acc_COMMON_INCLUDES_
#define PACC_Tracker_acc_COMMON_INCLUDES_
#include <stdlib.h>
#define S_FUNCTION_NAME simulink_only_sfcn
#define S_FUNCTION_LEVEL 2
#ifndef RTW_GENERATED_S_FUNCTION
#define RTW_GENERATED_S_FUNCTION
#endif
#include "sl_AsyncioQueue/AsyncioQueueCAPI.h"
#include "rtwtypes.h"
#include "simstruc.h"
#include "fixedpoint.h"
#include "rt_nonfinite.h"
#include "math.h"
#endif
#include "PACC_Tracker_acc_types.h"
#include "mwmathutil.h"
#include <stddef.h>
#include "rt_defines.h"
#include "simstruc_types.h"
typedef struct { real_T B_26_0_0 ; real_T B_26_1_8 ; real_T B_26_2_16 ;
real_T B_26_3_24 ; real_T B_26_4_32 ; real_T B_26_5_40 ; real_T B_26_6_48 ;
real_T B_26_7_56 ; real_T B_26_8_64 ; real_T B_26_9_72 ; real_T B_26_10_80 ;
real_T B_26_11_88 ; real_T B_26_12_96 ; real_T B_26_13_104 ; real_T
B_26_14_112 ; real_T B_26_15_120 ; real_T B_26_16_128 ; real_T B_26_17_136 ;
real_T B_26_18_144 ; real_T B_26_19_152 ; real_T B_26_20_160 ; real_T
B_26_21_168 ; real_T B_26_22_176 ; real_T B_26_23_184 ; real_T B_26_24_192 ;
real_T B_26_25_200 ; real_T B_26_26_208 [ 4 ] ; real_T B_26_30_240 ; real_T
B_26_31_248 ; real_T B_26_32_256 ; real_T B_26_33_264 ; real_T B_26_34_272 ;
real_T B_26_35_280 [ 2 ] ; real_T B_26_37_296 ; real_T B_26_38_304 ; real_T
B_26_39_312 ; real_T B_26_40_320 ; real_T B_26_41_328 ; real_T B_26_42_336 ;
real_T B_26_43_344 ; real_T B_26_44_352 ; real_T B_26_45_360 ; real_T
B_26_46_368 [ 2 ] ; real_T B_26_48_384 ; real_T B_26_49_392 ; real_T
B_26_50_400 ; real_T B_26_51_408 ; real_T B_26_52_416 ; real_T B_26_53_424 ;
real_T B_26_54_432 [ 5 ] ; real_T B_26_59_472 ; real_T B_26_60_480 ; real_T
B_26_61_488 ; real_T B_26_62_496 ; real_T B_26_63_504 ; real_T B_26_64_512 ;
real_T B_26_65_520 ; real_T B_26_66_528 ; real_T B_26_67_536 ; real_T
B_26_68_544 ; real_T B_26_69_552 ; real_T B_26_70_560 ; real_T B_26_71_568 ;
real_T B_26_72_576 ; real_T B_26_73_584 ; real_T B_26_74_592 ; real_T
B_26_75_600 ; real_T B_26_76_608 ; real_T B_26_77_616 ; real_T B_26_78_624 ;
real_T B_26_79_632 ; real_T B_26_80_640 ; real_T B_26_81_648 ; real_T
B_26_82_656 ; real_T B_26_83_664 ; real_T B_26_84_672 ; real_T B_26_85_680 ;
real_T B_26_86_688 ; real_T B_26_87_696 ; real_T B_26_88_704 ; real_T
B_26_89_712 ; real_T B_26_90_720 ; real_T B_26_91_728 ; real_T B_26_92_736 ;
real_T B_26_93_744 ; real_T B_26_94_752 ; real_T B_26_95_760 ; real_T
B_26_96_768 ; real_T B_26_97_776 ; real_T B_26_98_784 ; real_T B_26_99_792 ;
real_T B_26_100_800 ; real_T B_26_101_808 ; real_T B_26_102_816 ; real_T
B_26_103_824 ; real_T B_26_104_832 ; real_T B_26_105_840 ; real_T
B_26_106_848 ; real_T B_26_107_856 ; real_T B_26_108_864 ; real_T
B_26_109_872 ; real_T B_26_110_880 ; real_T B_26_111_888 ; real_T
B_26_112_896 [ 5 ] ; real_T B_26_117_936 ; real_T B_26_118_944 ; real_T
B_26_119_952 ; real_T B_26_120_960 ; real_T B_26_121_968 ; real_T
B_26_122_976 ; real_T B_26_123_984 ; real_T B_26_124_992 ; real_T
B_26_125_1000 ; real_T B_26_126_1008 ; real_T B_26_127_1016 ; real_T
B_26_128_1024 ; real_T B_26_129_1032 ; real_T B_26_130_1040 ; real_T
B_26_131_1048 ; real_T B_26_132_1056 ; real_T B_26_133_1064 ; real_T
B_26_134_1072 ; real_T B_26_135_1080 ; real_T B_26_136_1088 ; real_T
B_26_137_1096 ; real_T B_26_138_1104 ; real_T B_26_139_1112 ; real_T
B_26_140_1120 ; real_T B_26_141_1128 ; real_T B_26_142_1136 ; real_T
B_26_143_1144 ; real_T B_26_144_1152 ; real_T B_26_145_1160 ; real_T
B_26_146_1168 ; real_T B_26_147_1176 ; real_T B_26_148_1184 ; real_T
B_26_149_1192 ; real_T B_26_150_1200 ; real_T B_26_151_1208 ; real_T
B_26_152_1216 ; real_T B_26_153_1224 ; real_T B_26_154_1232 ; real_T
B_26_155_1240 ; real_T B_26_156_1248 ; real_T B_26_157_1256 ; real_T
B_26_158_1264 ; real_T B_26_159_1272 ; real_T B_26_160_1280 ; real_T
B_26_161_1288 ; real_T B_26_162_1296 ; real_T B_26_163_1304 ; real_T
B_26_164_1312 ; real_T B_26_165_1320 ; real_T B_26_166_1328 ; real_T
B_26_167_1336 ; real_T B_26_168_1344 [ 2 ] ; real_T B_26_170_1360 ; real_T
B_26_171_1368 [ 2 ] ; real_T B_26_173_1384 ; real_T B_26_174_1392 ; real_T
B_26_175_1400 ; real_T B_26_176_1408 ; real_T B_26_177_1416 [ 2 ] ; real_T
B_26_179_1432 ; real_T B_26_180_1440 ; real_T B_26_181_1448 ; real_T
B_26_182_1456 ; real_T B_26_183_1464 ; real_T B_26_184_1472 ; real_T
B_26_185_1480 ; real_T B_26_186_1488 ; real_T B_26_187_1496 [ 3 ] ; real_T
B_26_190_1520 ; real_T B_26_191_1528 ; real_T B_26_192_1536 ; real_T
B_26_193_1544 ; real_T B_26_194_1552 ; real_T B_26_195_1560 ; real_T
B_26_196_1568 ; real_T B_26_197_1576 ; real_T B_26_198_1584 ; real_T
B_26_199_1592 ; real_T B_26_200_1600 ; real_T B_26_201_1608 ; real_T
B_26_202_1616 ; real_T B_26_203_1624 ; real_T B_26_204_1632 ; real_T
B_26_205_1640 ; real_T B_26_206_1648 ; real_T B_26_207_1656 ; real_T
B_26_208_1664 ; real_T B_26_209_1672 ; real_T B_26_210_1680 ; real_T
B_26_211_1688 ; real_T B_26_212_1696 ; real_T B_26_213_1704 ; real_T
B_26_214_1712 ; real_T B_26_215_1720 ; real_T B_26_216_1728 [ 6 ] ; real_T
B_26_222_1776 ; real_T B_26_223_1784 ; real_T B_26_224_1792 ; real_T
B_26_225_1800 ; real_T B_26_226_1808 [ 6 ] ; real_T B_26_232_1856 ; real_T
B_26_233_1864 ; real_T B_26_234_1872 ; real_T B_26_235_1880 ; real_T
B_26_236_1888 ; real_T B_26_237_1896 ; real_T B_26_238_1904 ; real_T
B_26_239_1912 ; real_T B_26_240_1920 [ 6 ] ; real_T B_26_246_1968 ; real_T
B_26_247_1976 ; real_T B_26_248_1984 ; real_T B_26_249_1992 ; real_T
B_26_250_2000 [ 6 ] ; real_T B_26_256_2048 ; real_T B_26_257_2056 ; real_T
B_26_258_2064 ; real_T B_26_259_2072 [ 3 ] ; real_T B_26_262_2096 ; real_T
B_26_263_2104 ; real_T B_26_264_2112 ; real_T B_26_265_2120 ; real_T
B_26_266_2128 ; real_T B_26_267_2136 ; real_T B_26_268_2144 ; real_T
B_26_269_2152 ; real_T B_26_270_2160 ; real_T B_26_271_2168 ; real_T
B_26_272_2176 ; real_T B_26_273_2184 ; real_T B_26_274_2192 ; real_T
B_26_275_2200 ; real_T B_26_276_2208 ; real_T B_26_277_2216 ; real_T
B_26_278_2224 ; real_T B_26_279_2232 ; real_T B_26_280_2240 ; real_T
B_26_281_2248 ; real_T B_26_282_2256 ; real_T B_26_283_2264 ; real_T
B_26_284_2272 ; real_T B_26_285_2280 ; real_T B_26_286_2288 ; real_T
B_26_287_2296 ; real_T B_26_288_2304 [ 6 ] ; real_T B_26_294_2352 ; real_T
B_26_295_2360 ; real_T B_26_296_2368 ; real_T B_26_297_2376 ; real_T
B_26_298_2384 [ 6 ] ; real_T B_26_304_2432 ; real_T B_26_305_2440 ; real_T
B_26_306_2448 ; real_T B_26_307_2456 ; real_T B_26_308_2464 ; real_T
B_26_309_2472 ; real_T B_26_310_2480 ; real_T B_26_311_2488 ; real_T
B_26_312_2496 [ 6 ] ; real_T B_26_318_2544 ; real_T B_26_319_2552 ; real_T
B_26_320_2560 ; real_T B_26_321_2568 ; real_T B_26_322_2576 [ 6 ] ; real_T
B_26_328_2624 ; real_T B_25_329_2632 ; real_T B_22_330_2640 ; real_T
B_22_331_2648 ; real_T B_21_332_2656 ; real_T B_21_333_2664 ; real_T
B_20_334_2672 ; real_T B_20_335_2680 ; real_T B_19_336_2688 ; real_T
B_19_337_2696 ; real_T B_18_338_2704 ; real_T B_18_339_2712 ; real_T
B_17_340_2720 ; real_T B_17_341_2728 ; real_T B_16_342_2736 ; real_T
B_15_343_2744 ; real_T B_15_344_2752 ; real_T B_14_345_2760 ; real_T
B_11_346_2768 ; real_T B_11_347_2776 ; real_T B_10_348_2784 ; real_T
B_10_349_2792 ; real_T B_9_350_2800 ; real_T B_9_351_2808 ; real_T
B_8_352_2816 ; real_T B_8_353_2824 ; real_T B_7_354_2832 ; real_T
B_7_355_2840 ; real_T B_6_356_2848 ; real_T B_6_357_2856 ; real_T
B_5_358_2864 ; real_T B_4_359_2872 ; real_T B_4_360_2880 ; real_T
B_1_361_2888 ; real_T B_0_362_2896 [ 2 ] ; real_T B_0_364_2912 [ 2 ] ; real_T
B_0_366_2928 [ 2 ] ; real_T B_0_368_2944 [ 4 ] ; real_T B_0_372_2976 ; real_T
B_0_373_2984 ; real_T B_0_374_2992 [ 41 ] ; real_T B_0_415_3320 [ 164 ] ;
real_T B_0_579_4632 [ 82 ] ; real_T B_0_661_5288 ; real_T B_0_662_5296 [ 4 ]
; boolean_T B_26_666_5328 [ 104 ] ; boolean_T B_26_770_5432 ; boolean_T
B_26_771_5433 ; boolean_T B_26_772_5434 ; boolean_T B_0_773_5435 [ 104 ] ;
char_T pad_B_0_773_5435 [ 5 ] ; } B_PACC_Tracker_T ; typedef struct { real_T
Delay_DSTATE ; real_T Delay1_DSTATE ; real_T Delay_DSTATE_p ; real_T
Delay1_DSTATE_a ; real_T last_mv_DSTATE ; real_T UnitDelay_DSTATE ; real_T
DelayInput1_DSTATE ; real_T Delay_DSTATE_c ; real_T Delay_DSTATE_h ; real_T
Delay_DSTATE_d ; real_T Delay_DSTATE_dv ; real_T DelayInput1_DSTATE_e ;
real_T Delay_DSTATE_h0 ; real_T Delay_DSTATE_f ; real_T Delay_DSTATE_j ;
real_T Delay_DSTATE_ca ; real_T last_x_PreviousInput [ 4 ] ; real_T
Memory1_PreviousInput ; real_T Memory_PreviousInput ; real_T
Memory1_PreviousInput_f ; real_T Memory2_PreviousInput ; real_T
Memory1_PreviousInput_o ; real_T Memory2_PreviousInput_i ; real_T
Memory1_PreviousInput_og ; real_T Memory2_PreviousInput_k ; real_T
Memory1_PreviousInput_g ; real_T Memory2_PreviousInput_h ; real_T
Memory1_PreviousInput_p ; real_T Memory_PreviousInput_o ; real_T
Memory1_PreviousInput_j ; real_T Memory2_PreviousInput_ku ; real_T
Memory1_PreviousInput_jk ; real_T Memory2_PreviousInput_b ; real_T
Memory1_PreviousInput_l ; real_T Memory2_PreviousInput_m ; real_T
Memory1_PreviousInput_m ; real_T Memory2_PreviousInput_ki ; struct { real_T
modelTStart ; } TransportDelay_RWORK ; struct { real_T modelTStart ; }
TransportDelay1_RWORK ; struct { real_T modelTStart ; } TransportDelay2_RWORK
; void * FromWorkspace_PWORK [ 3 ] ; struct { void * TUbufferPtrs [ 2 ] ; }
TransportDelay_PWORK ; struct { void * TUbufferPtrs [ 2 ] ; }
TransportDelay1_PWORK ; struct { void * TUbufferPtrs [ 2 ] ; }
TransportDelay2_PWORK ; void * FromWorkspace_PWORK_g [ 3 ] ; struct { void *
AQHandles ; } _asyncqueue_inserted_for_ToWorkspace_PWORK ; void * Scope_PWORK
[ 2 ] ; void * Scope1_PWORK ; void * Scope_PWORK_i ; void * Scope2_PWORK ;
void * Scope3_PWORK ; void * Scope4_PWORK ; void * Scope5_PWORK ; void *
Scope7_PWORK ; void * Scope_PWORK_i5 ; void * Scope1_PWORK_b ; void *
Scope3_PWORK_g ; void * Scope4_PWORK_c ; void * Scope5_PWORK_b ; void *
Scope_PWORK_l [ 2 ] ; void * Scope1_PWORK_e ; void * Scope2_PWORK_n ; void *
Scope3_PWORK_d ; void * Scope4_PWORK_n ; void * Scope5_PWORK_f [ 2 ] ; void *
Scope6_PWORK ; void * Scope7_PWORK_g ; void * Scope8_PWORK ; void *
Scope5_PWORK_p ; void * Scope_PWORK_o ; void * Scope1_PWORK_h [ 4 ] ; void *
Scope2_PWORK_l ; void * Scope3_PWORK_a [ 4 ] ; void * Scope1_PWORK_i ; void *
Scope3_PWORK_j [ 2 ] ; void * Scope1_PWORK_c ; void * Scope3_PWORK_e [ 2 ] ;
void * Scope1_PWORK_d ; void * Scope2_PWORK_nv [ 2 ] ; void * Scope3_PWORK_k
[ 2 ] ; void * Scope1_PWORK_ed ; void * Scope2_PWORK_d [ 2 ] ; void *
Scope3_PWORK_b [ 2 ] ; struct { void * AQHandles ; }
TAQSigLogging_InsertedFor_we_F_at_outport_0_PWORK ; void *
FromWorkspace_PWORK_h [ 3 ] ; void * Scope1_PWORK_be ; void * Scope2_PWORK_dj
[ 2 ] ; void * Scope_PWORK_n ; void * Scope2_PWORK_h ; void * Scope3_PWORK_eb
; void * Scope4_PWORK_e ; void * Scope5_PWORK_d ; void * Scope7_PWORK_a ;
void * Scope1_PWORK_b2 ; void * Scope3_PWORK_i ; void * Scope5_PWORK_h ; void
* Scope_PWORK_p [ 2 ] ; void * Scope1_PWORK_l ; void * Scope2_PWORK_m ; void
* Scope3_PWORK_gv ; void * Scope4_PWORK_p ; void * Scope5_PWORK_bt [ 2 ] ;
void * Scope6_PWORK_b ; void * Scope7_PWORK_f ; void * Scope8_PWORK_l ; void
* Scope5_PWORK_l ; void * Scope_PWORK_a ; void * Scope1_PWORK_n [ 4 ] ; void
* Scope2_PWORK_o ; void * Scope3_PWORK_m [ 4 ] ; void * Scope1_PWORK_d3 ;
void * Scope3_PWORK_n [ 2 ] ; void * Scope1_PWORK_bc ; void * Scope3_PWORK_km
[ 2 ] ; void * Scope1_PWORK_a ; void * Scope2_PWORK_j [ 2 ] ; void *
Scope3_PWORK_jp [ 2 ] ; void * Scope1_PWORK_hv ; void * Scope2_PWORK_e [ 2 ]
; void * Scope3_PWORK_en [ 2 ] ; int32_T MATLABFunction_sysIdxToRun ; int32_T
TmpAtomicSubsysAtMultiportSwitchInport3_sysIdxToRun ; int32_T
TmpAtomicSubsysAtMultiportSwitchInport2_sysIdxToRun ; int32_T
MATLABFunction_sysIdxToRun_a ; int32_T MATLABFunction_sysIdxToRun_l ; int32_T
MATLABFunction_sysIdxToRun_c ; int32_T MATLABFunction_sysIdxToRun_g ; int32_T
MATLABFunction_sysIdxToRun_o ; int32_T Gearshiftinglogic_sysIdxToRun ;
int32_T Clutch1_sysIdxToRun ; int32_T MATLABFunction_sysIdxToRun_k ; int32_T
MATLABFunction_sysIdxToRun_n ; int32_T
TmpAtomicSubsysAtMultiportSwitchInport3_sysIdxToRun_b ; int32_T
TmpAtomicSubsysAtMultiportSwitchInport2_sysIdxToRun_b ; int32_T
MATLABFunction_sysIdxToRun_ce ; int32_T MATLABFunction_sysIdxToRun_e ;
int32_T MATLABFunction_sysIdxToRun_l5 ; int32_T MATLABFunction_sysIdxToRun_l4
; int32_T MATLABFunction_sysIdxToRun_j ; int32_T
Gearshiftinglogic_sysIdxToRun_a ; int32_T Clutch1_sysIdxToRun_n ; int32_T
MATLABFunction_sysIdxToRun_a3 ; int32_T TriggeredSubsystem_sysIdxToRun ;
int32_T MATLABFunction_sysIdxToRun_f ; int32_T MATLABFunction_sysIdxToRun_h ;
int32_T optimizer_sysIdxToRun ; int_T FromWorkspace_IWORK ; struct { int_T
Tail ; int_T Head ; int_T Last ; int_T CircularBufSize ; int_T MaxNewBufSize
; } TransportDelay_IWORK ; struct { int_T Tail ; int_T Head ; int_T Last ;
int_T CircularBufSize ; int_T MaxNewBufSize ; } TransportDelay1_IWORK ;
struct { int_T Tail ; int_T Head ; int_T Last ; int_T CircularBufSize ; int_T
MaxNewBufSize ; } TransportDelay2_IWORK ; int_T FromWorkspace_IWORK_p ; int_T
FromWorkspace_IWORK_a ; int8_T TriggeredSubsystem_SubsysRanBC ; boolean_T
Memory_PreviousInput_c [ 104 ] ; boolean_T Memory_PreviousInput_f ; char_T
pad_Memory_PreviousInput_f [ 6 ] ; } DW_PACC_Tracker_T ; typedef struct {
real_T Integrator1_CSTATE ; real_T Integrator1_CSTATE_h ; real_T
Integrator_CSTATE ; real_T Integrator_CSTATE_g ; real_T Integrator_CSTATE_gm
; real_T Integrator_CSTATE_e ; real_T Integrator_CSTATE_n ; real_T
Integrator_CSTATE_p ; real_T Integrator_CSTATE_j ; real_T Integrator_CSTATE_l
; real_T Integrator_CSTATE_nk ; real_T Integrator_CSTATE_g3 ; real_T
TransferFcn_CSTATE ; real_T Integrator_CSTATE_a ; real_T Integrator_CSTATE_b
; real_T TransferFcn_CSTATE_c ; real_T Integrator_CSTATE_m ; real_T
TransferFcn3_CSTATE ; real_T Filter_CSTATE ; real_T TransferFcn_CSTATE_e ;
real_T Integrator_CSTATE_g0 ; real_T TransferFcn3_CSTATE_a ; }
X_PACC_Tracker_T ; typedef struct { real_T Integrator1_CSTATE ; real_T
Integrator1_CSTATE_h ; real_T Integrator_CSTATE ; real_T Integrator_CSTATE_g
; real_T Integrator_CSTATE_gm ; real_T Integrator_CSTATE_e ; real_T
Integrator_CSTATE_n ; real_T Integrator_CSTATE_p ; real_T Integrator_CSTATE_j
; real_T Integrator_CSTATE_l ; real_T Integrator_CSTATE_nk ; real_T
Integrator_CSTATE_g3 ; real_T TransferFcn_CSTATE ; real_T Integrator_CSTATE_a
; real_T Integrator_CSTATE_b ; real_T TransferFcn_CSTATE_c ; real_T
Integrator_CSTATE_m ; real_T TransferFcn3_CSTATE ; real_T Filter_CSTATE ;
real_T TransferFcn_CSTATE_e ; real_T Integrator_CSTATE_g0 ; real_T
TransferFcn3_CSTATE_a ; } XDot_PACC_Tracker_T ; typedef struct { boolean_T
Integrator1_CSTATE ; boolean_T Integrator1_CSTATE_h ; boolean_T
Integrator_CSTATE ; boolean_T Integrator_CSTATE_g ; boolean_T
Integrator_CSTATE_gm ; boolean_T Integrator_CSTATE_e ; boolean_T
Integrator_CSTATE_n ; boolean_T Integrator_CSTATE_p ; boolean_T
Integrator_CSTATE_j ; boolean_T Integrator_CSTATE_l ; boolean_T
Integrator_CSTATE_nk ; boolean_T Integrator_CSTATE_g3 ; boolean_T
TransferFcn_CSTATE ; boolean_T Integrator_CSTATE_a ; boolean_T
Integrator_CSTATE_b ; boolean_T TransferFcn_CSTATE_c ; boolean_T
Integrator_CSTATE_m ; boolean_T TransferFcn3_CSTATE ; boolean_T Filter_CSTATE
; boolean_T TransferFcn_CSTATE_e ; boolean_T Integrator_CSTATE_g0 ; boolean_T
TransferFcn3_CSTATE_a ; } XDis_PACC_Tracker_T ; typedef struct { ZCSigState
TriggeredSubsystem_Trig_ZCE ; } PrevZCX_PACC_Tracker_T ; typedef struct {
const real_T B_26_1134_7600 ; } ConstB_PACC_Tracker_T ;
#define PACC_Tracker_rtC(S) ((ConstB_PACC_Tracker_T *) _ssGetConstBlockIO(S))
typedef struct { real_T optimizer_A_Size [ 2 ] ; real_T optimizer_A [ 16 ] ;
real_T optimizer_Ac_Size [ 2 ] ; real_T optimizer_Ac [ 728 ] ; real_T
optimizer_Bu_Size [ 2 ] ; real_T optimizer_Bu [ 4 ] ; real_T
optimizer_Bv_Size [ 2 ] ; real_T optimizer_Bv [ 8 ] ; real_T optimizer_C_Size
[ 2 ] ; real_T optimizer_C [ 8 ] ; real_T optimizer_Dv_Size [ 2 ] ; real_T
pooled1 [ 4 ] ; real_T optimizer_Ecc_Size [ 2 ] ; real_T pooled2 ; real_T
optimizer_Fcc_Size [ 2 ] ; real_T pooled3 [ 2 ] ; real_T optimizer_H_Size [ 2
] ; real_T optimizer_H [ 49 ] ; real_T optimizer_Hinv_Size [ 2 ] ; real_T
optimizer_Hinv [ 49 ] ; real_T optimizer_I1_Size [ 2 ] ; real_T optimizer_I1
[ 40 ] ; real_T optimizer_Kr_Size [ 2 ] ; real_T optimizer_Kr [ 480 ] ;
real_T optimizer_Ku1_Size [ 2 ] ; real_T optimizer_Ku1 [ 6 ] ; real_T
optimizer_Kut_Size [ 2 ] ; real_T optimizer_Kut [ 240 ] ; real_T
optimizer_Kv_Size [ 2 ] ; real_T optimizer_Kv [ 492 ] ; real_T
optimizer_Kx_Size [ 2 ] ; real_T optimizer_Kx [ 24 ] ; real_T
optimizer_L_Size [ 2 ] ; real_T optimizer_L [ 8 ] ; real_T
optimizer_Linv_Size [ 2 ] ; real_T optimizer_Linv [ 49 ] ; real_T
optimizer_M_Size [ 2 ] ; real_T optimizer_M [ 8 ] ; real_T
optimizer_Mlim_Size [ 2 ] ; real_T optimizer_Mlim [ 104 ] ; real_T
optimizer_Mu1_Size [ 2 ] ; real_T optimizer_Mu1 [ 104 ] ; real_T
optimizer_Mv_Size [ 2 ] ; real_T optimizer_Mv [ 8528 ] ; real_T
optimizer_Mx_Size [ 2 ] ; real_T optimizer_Mx [ 416 ] ; real_T
optimizer_RMDscale_Size [ 2 ] ; real_T pooled4 ; real_T
optimizer_RYscale_Size [ 2 ] ; real_T optimizer_RYscale [ 2 ] ; real_T
optimizer_utarget_Size [ 2 ] ; real_T optimizer_utarget [ 40 ] ; real_T
optimizer_Mrows_Size [ 2 ] ; int32_T optimizer_Mrows [ 104 ] ; real_T
optimizer_Ndis_Size [ 2 ] ; int32_T pooled5 ; char_T pad_pooled5 [ 4 ] ;
real_T optimizer_UseActiveSetSolver_Size [ 2 ] ; int32_T pooled6 ; char_T
pad_pooled6 [ 4 ] ; real_T optimizer_degrees_Size [ 2 ] ; int32_T
optimizer_degrees ; char_T pad_optimizer_degrees [ 4 ] ; real_T
optimizer_m_Size [ 2 ] ; int32_T optimizer_m ; char_T pad_optimizer_m [ 4 ] ;
real_T optimizer_myindex_Size [ 2 ] ; int32_T optimizer_myindex [ 2 ] ;
real_T optimizer_nv_Size [ 2 ] ; int32_T pooled7 ; char_T pad_pooled7 [ 4 ] ;
real_T optimizer_nx_Size [ 2 ] ; int32_T pooled8 ; char_T pad_pooled8 [ 4 ] ;
real_T optimizer_p_Size [ 2 ] ; int32_T optimizer_p ; char_T pad_optimizer_p
[ 4 ] ; real_T optimizer_CustomEstimation_Size [ 2 ] ; boolean_T pooled9 ;
char_T pad_pooled9 [ 7 ] ; real_T optimizer_isDouble_Size [ 2 ] ; boolean_T
pooled10 ; char_T pad_pooled10 [ 7 ] ; } ConstP_PACC_Tracker_T ; struct
P_PACC_Tracker_T_ { real_T P_0 [ 2 ] ; struct_EguVuVLhIVflD1vdQ1X56D P_1 ;
real_T P_2 [ 2 ] ; struct_EguVuVLhIVflD1vdQ1X56D P_3 ; real_T P_4 [ 2 ] ;
struct_NaJK3gGKtW7lXsiK3AaZHF P_5 ; real_T P_6 [ 2 ] ;
struct_NaJK3gGKtW7lXsiK3AaZHF P_7 ; real_T P_8 [ 2 ] ;
struct_sATlPHlr4n2m9cYqbnzgWC P_9 ; real_T P_10 ; real_T P_11 ; real_T P_12 ;
real_T P_13 ; real_T P_14 ; real_T P_15 ; real_T P_16 ; real_T P_17 ; real_T
P_18 ; real_T P_19 ; real_T P_20 ; real_T P_21 ; real_T P_22 ; real_T P_23 ;
real_T P_24 ; real_T P_25 ; real_T P_26 [ 41 ] ; real_T P_27 [ 41 ] ; real_T
P_28 ; real_T P_29 ; real_T P_30 [ 41 ] ; real_T P_31 [ 41 ] ; real_T P_32 ;
real_T P_33 ; real_T P_34 ; real_T P_35 [ 41 ] ; real_T P_36 [ 41 ] ; real_T
P_37 ; real_T P_38 ; real_T P_39 [ 41 ] ; real_T P_40 [ 41 ] ; real_T P_41 ;
real_T P_42 ; real_T P_43 ; real_T P_44 [ 41 ] ; real_T P_45 [ 41 ] ; real_T
P_46 ; real_T P_47 ; real_T P_48 [ 41 ] ; real_T P_49 [ 41 ] ; real_T P_50 ;
real_T P_51 ; real_T P_52 ; real_T P_53 [ 41 ] ; real_T P_54 [ 41 ] ; real_T
P_55 ; real_T P_56 ; real_T P_57 [ 41 ] ; real_T P_58 [ 41 ] ; real_T P_59 [
4 ] ; real_T P_60 ; real_T P_61 ; real_T P_62 ; real_T P_63 ; real_T P_64 ;
real_T P_65 [ 2 ] ; real_T P_66 ; real_T P_67 ; real_T P_68 ; real_T P_69 ;
real_T P_70 ; real_T P_71 ; real_T P_72 ; real_T P_73 ; real_T P_74 ; real_T
P_75 ; real_T P_76 ; real_T P_77 ; real_T P_78 ; real_T P_79 ; real_T P_80 ;
real_T P_81 ; real_T P_82 ; real_T P_83 ; real_T P_84 ; real_T P_85 ; real_T
P_86 [ 5 ] ; real_T P_87 ; real_T P_88 ; real_T P_89 ; real_T P_90 ; real_T
P_91 ; real_T P_92 ; real_T P_93 ; real_T P_94 ; real_T P_95 ; real_T P_96 ;
real_T P_97 ; real_T P_98 [ 27 ] ; real_T P_99 [ 27 ] ; real_T P_100 ; real_T
P_101 ; real_T P_102 ; real_T P_103 ; real_T P_104 ; real_T P_105 ; real_T
P_106 ; real_T P_107 ; real_T P_108 ; real_T P_109 ; real_T P_110 ; real_T
P_111 ; real_T P_112 ; real_T P_113 ; real_T P_114 ; real_T P_115 ; real_T
P_116 ; real_T P_117 ; real_T P_118 ; real_T P_119 ; real_T P_120 ; real_T
P_121 ; real_T P_122 ; real_T P_123 ; real_T P_124 ; real_T P_125 ; real_T
P_126 ; real_T P_127 ; real_T P_128 ; real_T P_129 ; real_T P_130 ; real_T
P_131 ; real_T P_132 ; real_T P_133 ; real_T P_134 ; real_T P_135 ; real_T
P_136 ; real_T P_137 ; real_T P_138 ; real_T P_139 ; real_T P_140 ; real_T
P_141 ; real_T P_142 ; real_T P_143 ; real_T P_144 ; real_T P_145 ; real_T
P_146 ; real_T P_147 ; real_T P_148 ; real_T P_149 ; real_T P_150 ; real_T
P_151 ; real_T P_152 ; real_T P_153 ; real_T P_154 [ 5 ] ; real_T P_155 ;
real_T P_156 ; real_T P_157 ; real_T P_158 ; real_T P_159 ; real_T P_160 ;
real_T P_161 ; real_T P_162 ; real_T P_163 ; real_T P_164 ; real_T P_165 ;
real_T P_166 [ 27 ] ; real_T P_167 [ 27 ] ; real_T P_168 ; real_T P_169 ;
real_T P_170 ; real_T P_171 ; real_T P_172 ; real_T P_173 ; real_T P_174 ;
real_T P_175 ; real_T P_176 ; real_T P_177 ; real_T P_178 ; real_T P_179 ;
real_T P_180 ; real_T P_181 ; real_T P_182 ; real_T P_183 ; real_T P_184 ;
real_T P_185 ; real_T P_186 ; real_T P_187 ; real_T P_188 ; real_T P_189 ;
real_T P_190 ; real_T P_191 ; real_T P_192 ; real_T P_193 ; real_T P_194 ;
real_T P_195 ; real_T P_196 ; real_T P_197 ; real_T P_198 ; real_T P_199 ;
real_T P_200 ; real_T P_201 ; real_T P_202 ; real_T P_203 ; real_T P_204 ;
real_T P_205 ; real_T P_206 ; real_T P_207 ; real_T P_208 ; real_T P_209 ;
real_T P_210 ; real_T P_211 ; real_T P_212 ; real_T P_213 ; real_T P_214 ;
real_T P_215 ; real_T P_216 [ 2 ] ; real_T P_217 ; real_T P_218 [ 2 ] ;
real_T P_219 ; real_T P_220 ; real_T P_221 ; real_T P_222 ; real_T P_223 [ 2
] ; real_T P_224 ; real_T P_225 ; real_T P_226 ; real_T P_227 ; real_T P_228
; real_T P_229 ; real_T P_230 ; real_T P_231 ; real_T P_232 [ 3 ] ; real_T
P_233 ; real_T P_234 ; real_T P_235 ; real_T P_236 ; real_T P_237 ; real_T
P_238 ; real_T P_239 ; real_T P_240 ; real_T P_241 ; real_T P_242 ; real_T
P_243 ; real_T P_244 ; real_T P_245 ; real_T P_246 ; real_T P_247 ; real_T
P_248 ; real_T P_249 ; real_T P_250 ; real_T P_251 ; real_T P_252 ; real_T
P_253 ; real_T P_254 ; real_T P_255 ; real_T P_256 ; real_T P_257 ; real_T
P_258 ; real_T P_259 ; real_T P_260 ; real_T P_261 ; real_T P_262 ; real_T
P_263 ; real_T P_264 ; real_T P_265 [ 6 ] ; real_T P_266 ; real_T P_267 ;
real_T P_268 ; real_T P_269 ; real_T P_270 ; real_T P_271 ; real_T P_272 [ 6
] ; real_T P_273 ; real_T P_274 ; real_T P_275 ; real_T P_276 ; real_T P_277
; real_T P_278 ; real_T P_279 ; real_T P_280 ; real_T P_281 [ 6 ] ; real_T
P_282 ; real_T P_283 ; real_T P_284 ; real_T P_285 ; real_T P_286 ; real_T
P_287 ; real_T P_288 [ 6 ] ; real_T P_289 ; real_T P_290 ; real_T P_291 [ 3 ]
; real_T P_292 ; real_T P_293 ; real_T P_294 ; real_T P_295 ; real_T P_296 ;
real_T P_297 ; real_T P_298 ; real_T P_299 ; real_T P_300 ; real_T P_301 ;
real_T P_302 ; real_T P_303 ; real_T P_304 ; real_T P_305 ; real_T P_306 ;
real_T P_307 ; real_T P_308 ; real_T P_309 ; real_T P_310 ; real_T P_311 ;
real_T P_312 ; real_T P_313 ; real_T P_314 ; real_T P_315 ; real_T P_316 ;
real_T P_317 ; real_T P_318 ; real_T P_319 ; real_T P_320 ; real_T P_321 ;
real_T P_322 ; real_T P_323 ; real_T P_324 [ 6 ] ; real_T P_325 ; real_T
P_326 ; real_T P_327 ; real_T P_328 ; real_T P_329 ; real_T P_330 ; real_T
P_331 [ 6 ] ; real_T P_332 ; real_T P_333 ; real_T P_334 ; real_T P_335 ;
real_T P_336 ; real_T P_337 ; real_T P_338 ; real_T P_339 ; real_T P_340 [ 6
] ; real_T P_341 ; real_T P_342 ; real_T P_343 ; real_T P_344 ; real_T P_345
; real_T P_346 ; real_T P_347 [ 6 ] ; boolean_T P_348 [ 104 ] ; boolean_T
P_349 ; char_T pad_P_349 [ 7 ] ; } ; extern P_PACC_Tracker_T
PACC_Tracker_rtDefaultP ; extern const ConstB_PACC_Tracker_T
PACC_Tracker_rtInvariant ; extern const ConstP_PACC_Tracker_T
PACC_Tracker_rtConstP ;
#endif
