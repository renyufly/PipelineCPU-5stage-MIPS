/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

/* This file is designed for use with ISim build 0x7708f090 */

#define XSI_HIDE_SYMBOL_SPEC true
#include "xsi.h"
#include <memory.h>
#ifdef __GNUC__
#include <stdlib.h>
#else
#include <malloc.h>
#define alloca _alloca
#endif
static const char *ng0 = "D:/iseProject/P6_CPU/P6_CPU_V001/M_BE.v";
static unsigned int ng1[] = {1U, 0U};
static unsigned int ng2[] = {0U, 0U};
static unsigned int ng3[] = {15U, 0U};
static unsigned int ng4[] = {2U, 0U};
static unsigned int ng5[] = {3U, 0U};
static int ng6[] = {15, 0};
static int ng7[] = {0, 0};
static unsigned int ng8[] = {12U, 0U};
static int ng9[] = {31, 0};
static int ng10[] = {16, 0};
static int ng11[] = {7, 0};
static int ng12[] = {8, 0};
static unsigned int ng13[] = {4U, 0U};
static int ng14[] = {23, 0};
static unsigned int ng15[] = {8U, 0U};
static int ng16[] = {24, 0};



static void Always_30_0(char *t0)
{
    char t6[8];
    char t30[8];
    char t54[8];
    char t61[8];
    char *t1;
    char *t2;
    char *t3;
    char *t4;
    char *t5;
    char *t7;
    char *t8;
    unsigned int t9;
    unsigned int t10;
    unsigned int t11;
    unsigned int t12;
    unsigned int t13;
    unsigned int t14;
    unsigned int t15;
    unsigned int t16;
    unsigned int t17;
    unsigned int t18;
    unsigned int t19;
    unsigned int t20;
    char *t21;
    char *t22;
    unsigned int t23;
    unsigned int t24;
    unsigned int t25;
    unsigned int t26;
    unsigned int t27;
    char *t28;
    char *t29;
    char *t31;
    char *t32;
    unsigned int t33;
    unsigned int t34;
    unsigned int t35;
    unsigned int t36;
    unsigned int t37;
    unsigned int t38;
    unsigned int t39;
    unsigned int t40;
    unsigned int t41;
    unsigned int t42;
    unsigned int t43;
    unsigned int t44;
    char *t45;
    char *t46;
    unsigned int t47;
    unsigned int t48;
    unsigned int t49;
    unsigned int t50;
    unsigned int t51;
    char *t52;
    char *t53;
    unsigned int t55;
    unsigned int t56;
    unsigned int t57;
    unsigned int t58;
    unsigned int t59;
    unsigned int t60;
    int t62;
    int t63;
    int t64;
    int t65;
    int t66;
    int t67;
    int t68;
    int t69;

LAB0:    t1 = (t0 + 3008U);
    t2 = *((char **)t1);
    if (t2 == 0)
        goto LAB2;

LAB3:    goto *t2;

LAB2:    xsi_set_current_line(30, ng0);
    t2 = (t0 + 3328);
    *((int *)t2) = 1;
    t3 = (t0 + 3040);
    *((char **)t3) = t2;
    *((char **)t1) = &&LAB4;

LAB1:    return;
LAB4:    xsi_set_current_line(30, ng0);

LAB5:    xsi_set_current_line(31, ng0);
    t4 = (t0 + 1368U);
    t5 = *((char **)t4);
    t4 = ((char*)((ng1)));
    memset(t6, 0, 8);
    t7 = (t5 + 4);
    t8 = (t4 + 4);
    t9 = *((unsigned int *)t5);
    t10 = *((unsigned int *)t4);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t7);
    t13 = *((unsigned int *)t8);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t7);
    t17 = *((unsigned int *)t8);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB9;

LAB6:    if (t18 != 0)
        goto LAB8;

LAB7:    *((unsigned int *)t6) = 1;

LAB9:    t22 = (t6 + 4);
    t23 = *((unsigned int *)t22);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB10;

LAB11:    xsi_set_current_line(71, ng0);

LAB98:    xsi_set_current_line(72, ng0);
    t2 = ((char*)((ng2)));
    t3 = (t0 + 1928);
    xsi_vlogvar_assign_value(t3, t2, 0, 0, 4);

LAB12:    goto LAB2;

LAB8:    t21 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t21) = 1;
    goto LAB9;

LAB10:    xsi_set_current_line(31, ng0);

LAB13:    xsi_set_current_line(32, ng0);
    t28 = (t0 + 1048U);
    t29 = *((char **)t28);
    t28 = ((char*)((ng2)));
    memset(t30, 0, 8);
    t31 = (t29 + 4);
    t32 = (t28 + 4);
    t33 = *((unsigned int *)t29);
    t34 = *((unsigned int *)t28);
    t35 = (t33 ^ t34);
    t36 = *((unsigned int *)t31);
    t37 = *((unsigned int *)t32);
    t38 = (t36 ^ t37);
    t39 = (t35 | t38);
    t40 = *((unsigned int *)t31);
    t41 = *((unsigned int *)t32);
    t42 = (t40 | t41);
    t43 = (~(t42));
    t44 = (t39 & t43);
    if (t44 != 0)
        goto LAB17;

LAB14:    if (t42 != 0)
        goto LAB16;

LAB15:    *((unsigned int *)t30) = 1;

LAB17:    t46 = (t30 + 4);
    t47 = *((unsigned int *)t46);
    t48 = (~(t47));
    t49 = *((unsigned int *)t30);
    t50 = (t49 & t48);
    t51 = (t50 != 0);
    if (t51 > 0)
        goto LAB18;

LAB19:    xsi_set_current_line(36, ng0);
    t2 = (t0 + 1048U);
    t3 = *((char **)t2);
    t2 = ((char*)((ng4)));
    memset(t6, 0, 8);
    t4 = (t3 + 4);
    t5 = (t2 + 4);
    t9 = *((unsigned int *)t3);
    t10 = *((unsigned int *)t2);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t4);
    t13 = *((unsigned int *)t5);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t4);
    t17 = *((unsigned int *)t5);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB25;

LAB22:    if (t18 != 0)
        goto LAB24;

LAB23:    *((unsigned int *)t6) = 1;

LAB25:    t8 = (t6 + 4);
    t23 = *((unsigned int *)t8);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB26;

LAB27:    xsi_set_current_line(48, ng0);
    t2 = (t0 + 1048U);
    t3 = *((char **)t2);
    t2 = ((char*)((ng1)));
    memset(t6, 0, 8);
    t4 = (t3 + 4);
    t5 = (t2 + 4);
    t9 = *((unsigned int *)t3);
    t10 = *((unsigned int *)t2);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t4);
    t13 = *((unsigned int *)t5);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t4);
    t17 = *((unsigned int *)t5);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB53;

LAB50:    if (t18 != 0)
        goto LAB52;

LAB51:    *((unsigned int *)t6) = 1;

LAB53:    t8 = (t6 + 4);
    t23 = *((unsigned int *)t8);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB54;

LAB55:
LAB56:
LAB28:
LAB20:    goto LAB12;

LAB16:    t45 = (t30 + 4);
    *((unsigned int *)t30) = 1;
    *((unsigned int *)t45) = 1;
    goto LAB17;

LAB18:    xsi_set_current_line(32, ng0);

LAB21:    xsi_set_current_line(33, ng0);
    t52 = ((char*)((ng3)));
    t53 = (t0 + 1928);
    xsi_vlogvar_assign_value(t53, t52, 0, 0, 4);
    xsi_set_current_line(34, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    goto LAB20;

LAB24:    t7 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t7) = 1;
    goto LAB25;

LAB26:    xsi_set_current_line(36, ng0);

LAB29:    xsi_set_current_line(37, ng0);
    t21 = (t0 + 1208U);
    t22 = *((char **)t21);
    memset(t30, 0, 8);
    t21 = (t30 + 4);
    t28 = (t22 + 4);
    t33 = *((unsigned int *)t22);
    t34 = (t33 >> 1);
    t35 = (t34 & 1);
    *((unsigned int *)t30) = t35;
    t36 = *((unsigned int *)t28);
    t37 = (t36 >> 1);
    t38 = (t37 & 1);
    *((unsigned int *)t21) = t38;
    t29 = ((char*)((ng2)));
    memset(t54, 0, 8);
    t31 = (t30 + 4);
    t32 = (t29 + 4);
    t39 = *((unsigned int *)t30);
    t40 = *((unsigned int *)t29);
    t41 = (t39 ^ t40);
    t42 = *((unsigned int *)t31);
    t43 = *((unsigned int *)t32);
    t44 = (t42 ^ t43);
    t47 = (t41 | t44);
    t48 = *((unsigned int *)t31);
    t49 = *((unsigned int *)t32);
    t50 = (t48 | t49);
    t51 = (~(t50));
    t55 = (t47 & t51);
    if (t55 != 0)
        goto LAB33;

LAB30:    if (t50 != 0)
        goto LAB32;

LAB31:    *((unsigned int *)t54) = 1;

LAB33:    t46 = (t54 + 4);
    t56 = *((unsigned int *)t46);
    t57 = (~(t56));
    t58 = *((unsigned int *)t54);
    t59 = (t58 & t57);
    t60 = (t59 != 0);
    if (t60 > 0)
        goto LAB34;

LAB35:    xsi_set_current_line(42, ng0);
    t2 = (t0 + 1208U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 1);
    t11 = (t10 & 1);
    *((unsigned int *)t6) = t11;
    t12 = *((unsigned int *)t4);
    t13 = (t12 >> 1);
    t14 = (t13 & 1);
    *((unsigned int *)t2) = t14;
    t5 = ((char*)((ng1)));
    memset(t30, 0, 8);
    t7 = (t6 + 4);
    t8 = (t5 + 4);
    t15 = *((unsigned int *)t6);
    t16 = *((unsigned int *)t5);
    t17 = (t15 ^ t16);
    t18 = *((unsigned int *)t7);
    t19 = *((unsigned int *)t8);
    t20 = (t18 ^ t19);
    t23 = (t17 | t20);
    t24 = *((unsigned int *)t7);
    t25 = *((unsigned int *)t8);
    t26 = (t24 | t25);
    t27 = (~(t26));
    t33 = (t23 & t27);
    if (t33 != 0)
        goto LAB43;

LAB40:    if (t26 != 0)
        goto LAB42;

LAB41:    *((unsigned int *)t30) = 1;

LAB43:    t22 = (t30 + 4);
    t34 = *((unsigned int *)t22);
    t35 = (~(t34));
    t36 = *((unsigned int *)t30);
    t37 = (t36 & t35);
    t38 = (t37 != 0);
    if (t38 > 0)
        goto LAB44;

LAB45:
LAB46:
LAB36:    goto LAB28;

LAB32:    t45 = (t54 + 4);
    *((unsigned int *)t54) = 1;
    *((unsigned int *)t45) = 1;
    goto LAB33;

LAB34:    xsi_set_current_line(37, ng0);

LAB37:    xsi_set_current_line(38, ng0);
    t52 = ((char*)((ng5)));
    t53 = (t0 + 1928);
    xsi_vlogvar_assign_value(t53, t52, 0, 0, 4);
    xsi_set_current_line(39, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(40, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 65535U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 65535U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng6)));
    t28 = ((char*)((ng7)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB38;

LAB39:    goto LAB36;

LAB38:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB39;

LAB42:    t21 = (t30 + 4);
    *((unsigned int *)t30) = 1;
    *((unsigned int *)t21) = 1;
    goto LAB43;

LAB44:    xsi_set_current_line(42, ng0);

LAB47:    xsi_set_current_line(43, ng0);
    t28 = ((char*)((ng8)));
    t29 = (t0 + 1928);
    xsi_vlogvar_assign_value(t29, t28, 0, 0, 4);
    xsi_set_current_line(44, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(45, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 65535U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 65535U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng9)));
    t28 = ((char*)((ng10)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB48;

LAB49:    goto LAB46;

LAB48:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB49;

LAB52:    t7 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t7) = 1;
    goto LAB53;

LAB54:    xsi_set_current_line(48, ng0);

LAB57:    xsi_set_current_line(49, ng0);
    t21 = (t0 + 1208U);
    t22 = *((char **)t21);
    t21 = ((char*)((ng2)));
    memset(t30, 0, 8);
    t28 = (t22 + 4);
    t29 = (t21 + 4);
    t33 = *((unsigned int *)t22);
    t34 = *((unsigned int *)t21);
    t35 = (t33 ^ t34);
    t36 = *((unsigned int *)t28);
    t37 = *((unsigned int *)t29);
    t38 = (t36 ^ t37);
    t39 = (t35 | t38);
    t40 = *((unsigned int *)t28);
    t41 = *((unsigned int *)t29);
    t42 = (t40 | t41);
    t43 = (~(t42));
    t44 = (t39 & t43);
    if (t44 != 0)
        goto LAB61;

LAB58:    if (t42 != 0)
        goto LAB60;

LAB59:    *((unsigned int *)t30) = 1;

LAB61:    t32 = (t30 + 4);
    t47 = *((unsigned int *)t32);
    t48 = (~(t47));
    t49 = *((unsigned int *)t30);
    t50 = (t49 & t48);
    t51 = (t50 != 0);
    if (t51 > 0)
        goto LAB62;

LAB63:    xsi_set_current_line(54, ng0);
    t2 = (t0 + 1208U);
    t3 = *((char **)t2);
    t2 = ((char*)((ng1)));
    memset(t6, 0, 8);
    t4 = (t3 + 4);
    t5 = (t2 + 4);
    t9 = *((unsigned int *)t3);
    t10 = *((unsigned int *)t2);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t4);
    t13 = *((unsigned int *)t5);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t4);
    t17 = *((unsigned int *)t5);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB71;

LAB68:    if (t18 != 0)
        goto LAB70;

LAB69:    *((unsigned int *)t6) = 1;

LAB71:    t8 = (t6 + 4);
    t23 = *((unsigned int *)t8);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB72;

LAB73:    xsi_set_current_line(59, ng0);
    t2 = (t0 + 1208U);
    t3 = *((char **)t2);
    t2 = ((char*)((ng4)));
    memset(t6, 0, 8);
    t4 = (t3 + 4);
    t5 = (t2 + 4);
    t9 = *((unsigned int *)t3);
    t10 = *((unsigned int *)t2);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t4);
    t13 = *((unsigned int *)t5);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t4);
    t17 = *((unsigned int *)t5);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB81;

LAB78:    if (t18 != 0)
        goto LAB80;

LAB79:    *((unsigned int *)t6) = 1;

LAB81:    t8 = (t6 + 4);
    t23 = *((unsigned int *)t8);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB82;

LAB83:    xsi_set_current_line(64, ng0);
    t2 = (t0 + 1208U);
    t3 = *((char **)t2);
    t2 = ((char*)((ng5)));
    memset(t6, 0, 8);
    t4 = (t3 + 4);
    t5 = (t2 + 4);
    t9 = *((unsigned int *)t3);
    t10 = *((unsigned int *)t2);
    t11 = (t9 ^ t10);
    t12 = *((unsigned int *)t4);
    t13 = *((unsigned int *)t5);
    t14 = (t12 ^ t13);
    t15 = (t11 | t14);
    t16 = *((unsigned int *)t4);
    t17 = *((unsigned int *)t5);
    t18 = (t16 | t17);
    t19 = (~(t18));
    t20 = (t15 & t19);
    if (t20 != 0)
        goto LAB91;

LAB88:    if (t18 != 0)
        goto LAB90;

LAB89:    *((unsigned int *)t6) = 1;

LAB91:    t8 = (t6 + 4);
    t23 = *((unsigned int *)t8);
    t24 = (~(t23));
    t25 = *((unsigned int *)t6);
    t26 = (t25 & t24);
    t27 = (t26 != 0);
    if (t27 > 0)
        goto LAB92;

LAB93:
LAB94:
LAB84:
LAB74:
LAB64:    goto LAB56;

LAB60:    t31 = (t30 + 4);
    *((unsigned int *)t30) = 1;
    *((unsigned int *)t31) = 1;
    goto LAB61;

LAB62:    xsi_set_current_line(49, ng0);

LAB65:    xsi_set_current_line(50, ng0);
    t45 = ((char*)((ng1)));
    t46 = (t0 + 1928);
    xsi_vlogvar_assign_value(t46, t45, 0, 0, 4);
    xsi_set_current_line(51, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(52, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 255U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 255U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng11)));
    t28 = ((char*)((ng7)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB66;

LAB67:    goto LAB64;

LAB66:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB67;

LAB70:    t7 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t7) = 1;
    goto LAB71;

LAB72:    xsi_set_current_line(54, ng0);

LAB75:    xsi_set_current_line(55, ng0);
    t21 = ((char*)((ng4)));
    t22 = (t0 + 1928);
    xsi_vlogvar_assign_value(t22, t21, 0, 0, 4);
    xsi_set_current_line(56, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(57, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 255U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 255U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng6)));
    t28 = ((char*)((ng12)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB76;

LAB77:    goto LAB74;

LAB76:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB77;

LAB80:    t7 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t7) = 1;
    goto LAB81;

LAB82:    xsi_set_current_line(59, ng0);

LAB85:    xsi_set_current_line(60, ng0);
    t21 = ((char*)((ng13)));
    t22 = (t0 + 1928);
    xsi_vlogvar_assign_value(t22, t21, 0, 0, 4);
    xsi_set_current_line(61, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(62, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 255U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 255U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng14)));
    t28 = ((char*)((ng10)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB86;

LAB87:    goto LAB84;

LAB86:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB87;

LAB90:    t7 = (t6 + 4);
    *((unsigned int *)t6) = 1;
    *((unsigned int *)t7) = 1;
    goto LAB91;

LAB92:    xsi_set_current_line(64, ng0);

LAB95:    xsi_set_current_line(65, ng0);
    t21 = ((char*)((ng15)));
    t22 = (t0 + 1928);
    xsi_vlogvar_assign_value(t22, t21, 0, 0, 4);
    xsi_set_current_line(66, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    t2 = (t0 + 2088);
    xsi_vlogvar_assign_value(t2, t3, 0, 0, 32);
    xsi_set_current_line(67, ng0);
    t2 = (t0 + 1528U);
    t3 = *((char **)t2);
    memset(t6, 0, 8);
    t2 = (t6 + 4);
    t4 = (t3 + 4);
    t9 = *((unsigned int *)t3);
    t10 = (t9 >> 0);
    *((unsigned int *)t6) = t10;
    t11 = *((unsigned int *)t4);
    t12 = (t11 >> 0);
    *((unsigned int *)t2) = t12;
    t13 = *((unsigned int *)t6);
    *((unsigned int *)t6) = (t13 & 255U);
    t14 = *((unsigned int *)t2);
    *((unsigned int *)t2) = (t14 & 255U);
    t5 = (t0 + 2088);
    t7 = (t0 + 2088);
    t8 = (t7 + 72U);
    t21 = *((char **)t8);
    t22 = ((char*)((ng9)));
    t28 = ((char*)((ng16)));
    xsi_vlog_convert_partindices(t30, t54, t61, ((int*)(t21)), 2, t22, 32, 1, t28, 32, 1);
    t29 = (t30 + 4);
    t15 = *((unsigned int *)t29);
    t62 = (!(t15));
    t31 = (t54 + 4);
    t16 = *((unsigned int *)t31);
    t63 = (!(t16));
    t64 = (t62 && t63);
    t32 = (t61 + 4);
    t17 = *((unsigned int *)t32);
    t65 = (!(t17));
    t66 = (t64 && t65);
    if (t66 == 1)
        goto LAB96;

LAB97:    goto LAB94;

LAB96:    t18 = *((unsigned int *)t61);
    t67 = (t18 + 0);
    t19 = *((unsigned int *)t30);
    t20 = *((unsigned int *)t54);
    t68 = (t19 - t20);
    t69 = (t68 + 1);
    xsi_vlogvar_assign_value(t5, t6, t67, *((unsigned int *)t54), t69);
    goto LAB97;

}


extern void work_m_00000000003424624878_1158014626_init()
{
	static char *pe[] = {(void *)Always_30_0};
	xsi_register_didat("work_m_00000000003424624878_1158014626", "isim/mips_txt_isim_beh.exe.sim/work/m_00000000003424624878_1158014626.didat");
	xsi_register_executes(pe);
}
