#ifndef PACC_Tracker_acc_types_h_
#define PACC_Tracker_acc_types_h_
#include "rtwtypes.h"
#ifndef DEFINED_TYPEDEF_FOR_struct_sUVODNry4tDyWyEOxe2ZuB_
#define DEFINED_TYPEDEF_FOR_struct_sUVODNry4tDyWyEOxe2ZuB_
typedef struct { real_T AbsoluteTolerance ; real_T RelativeTolerance ;
int32_T MaxIterations ; uint8_T sl_padding0 [ 4 ] ; real_T
RelaxationParameter ; real_T PenaltyParameter ; real_T StepSize ; }
struct_sUVODNry4tDyWyEOxe2ZuB ;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_WTmPWsEMvOzNnnAVv5fQNC_
#define DEFINED_TYPEDEF_FOR_struct_WTmPWsEMvOzNnnAVv5fQNC_
typedef struct { int32_T MaxIterations ; uint8_T sl_padding0 [ 4 ] ; real_T
ConstraintTolerance ; boolean_T UseWarmStart ; uint8_T sl_padding1 [ 7 ] ; }
struct_WTmPWsEMvOzNnnAVv5fQNC ;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_WHjMt45Sk148iktWsfFxl_
#define DEFINED_TYPEDEF_FOR_struct_WHjMt45Sk148iktWsfFxl_
typedef struct { int32_T MaxIterations ; uint8_T sl_padding0 [ 4 ] ; real_T
ConstraintTolerance ; real_T OptimalityTolerance ; real_T
ComplementarityTolerance ; real_T StepTolerance ; }
struct_WHjMt45Sk148iktWsfFxl ;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_HAuMbsesMT3GRRifSkdH0F_
#define DEFINED_TYPEDEF_FOR_struct_HAuMbsesMT3GRRifSkdH0F_
typedef struct { int32_T MaxIterations ; uint8_T sl_padding0 [ 4 ] ; real_T
ConstraintTolerance ; boolean_T UseWarmStart ; uint8_T sl_padding1 [ 7 ] ;
real_T DiscreteConstraintTolerance ; boolean_T RoundingAtRootNode ; uint8_T
sl_padding2 [ 3 ] ; int32_T MaxPendingNodes ; } struct_HAuMbsesMT3GRRifSkdH0F
;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_sATlPHlr4n2m9cYqbnzgWC_
#define DEFINED_TYPEDEF_FOR_struct_sATlPHlr4n2m9cYqbnzgWC_
typedef struct { real_T T ; real_T s0 ; real_T a ; real_T b ; real_T delta ;
real_T a_min ; real_T a_max ; real_T tau_r ; real_T L ; real_T gap0 ; }
struct_sATlPHlr4n2m9cYqbnzgWC ;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_NaJK3gGKtW7lXsiK3AaZHF_
#define DEFINED_TYPEDEF_FOR_struct_NaJK3gGKtW7lXsiK3AaZHF_
typedef struct { real_T m ; real_T A ; real_T B ; real_T C ; real_T F_drive ;
real_T F_brake ; real_T Kp ; real_T Ki ; real_T tf ; real_T dt ; real_T
v_hold ; real_T hb_hold ; } struct_NaJK3gGKtW7lXsiK3AaZHF ;
#endif
#ifndef DEFINED_TYPEDEF_FOR_struct_EguVuVLhIVflD1vdQ1X56D_
#define DEFINED_TYPEDEF_FOR_struct_EguVuVLhIVflD1vdQ1X56D_
typedef struct { real_T rpm [ 25 ] ; real_T Tq [ 19 ] ; real_T tbl [ 475 ] ;
real_T kT ; real_T idle ; real_T Te_off ; real_T v_cut ; }
struct_EguVuVLhIVflD1vdQ1X56D ;
#endif
typedef struct P_PACC_Tracker_T_ P_PACC_Tracker_T ;
#endif
