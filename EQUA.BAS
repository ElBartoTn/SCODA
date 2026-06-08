5 SCREEN 2
10 lx = 500: ly = 250
20 pp = SQR(3) / 2
30 ui = 0: um = 6.283184: vi = 0: vm = 6.283184
40 du = (um - ui) / 1000: dv = (vm - vi) / 1000
100 INPUT "Paramätres U et V initiaux"; u, v
105 GOSUB 1000: GOSUB 1100
107 xx = xp: yy = yp
110 INPUT "Vitesses initiales TU ET TV "; tu, tv
111 IF tu = 0 AND tv = 0 THEN 110
112 GOSUB 1200
113 mv = SQR(ux * ux + uy * uy + uz * uz) * tu + SQR(vx * vx + vy * vy + vz * vz) * tv
115 dt = 2 / mv
117 CLS : GOSUB 2000
120 FOR i = 1 TO 5000
125 GOSUB 1500: GOSUB 1700
130 u = u + dt * tu: v = v + dt * tv
140 tu = tu + dt * gu: tv = tv + dt * gv
150 GOSUB 1000: GOSUB 1100
155 GOSUB 1200
157 n = (uy * vz - uz * vy) + (uz * vx - ux * vz) + (ux * vy - uy * vx)
158 IF n < 0 THEN PSET (xp, yp): GOTO 170
160 LINE (xx, yy)-(xp, yp)
170 xx = xp: yy = yp
180 NEXT i: INPUT r$: END


1000 REM
1005 r1 = 80: r2 = 40
1010 x = COS(u) * (r1 + r2 * COS(v))
1020 y = SIN(u) * (r1 + r2 * COS(v))
1030 z = r2 * SIN(v)
1040 RETURN

1100 REM
1110 REM
1120 xp = lx / 2 + (y - x) * pp
1130 yp = (ly + x + y) / 2 - z
1140 RETURN

1200 REM
1205 REM
1210 REM
1220 us = u: vs = v: GOSUB 1000: x0 = x: y0 = y: z0 = z
1230 u = u + du: GOSUB 1000: x1 = x: y1 = y: z1 = z
1240 u = us: v = v + dv: GOSUB 1000
1250 ux = (x1 - x0) / du: vx = (x - x0) / dv
1260 uy = (y1 - y0) / du: vy = (y - y0) / dv
1270 uz = (z1 - z0) / du: vz = (z - z0) / dv
1280 v = vs: RETURN


1500 REM
1510 REM
1520 u0 = u: v0 = v: GOSUB 1200
1530 u1 = ux: u2 = uy: u3 = uz
1540 v1 = vx: v2 = vy: v3 = vz
1550 u = u + du: GOSUB 1200
1560 ex = (ux - u1) / du: fx = (vx - v1) / du
1570 ey = (uy - u2) / du: fy = (vy - v2) / du
1580 ez = (uz - u3) / du: fz = (vz - v3) / du
1590 u = u0: v = v0 + dv: GOSUB 1200
1600 gx = (vx - v1) / dv
1610 gy = (vy - v2) / dv
1620 gz = (vz - v3) / dv
1630 v = v0: GOSUB 1200
1640 RETURN

1699 REM
1700 uu = ux * ux + uy * uy + uz * uz
1710 uv = ux * vx + uy * vy + uz * vz
1720 vv = vx * vx + vy * vy + vz * vz
1730 ue = ux * ex + uy * ey + uz * ez
1740 uf = ux * fx + uy * fy + uz * fz
1750 ug = ux * gx + uy * gy + uz * gz
1760 ve = vx * ex + vy * ey + vz * ez
1770 vf = vx * fx + vy * fy + vz * fz
1780 vg = vx * gx + vy * gy + vz * gz
1790 cu = -(tu * tu * ue + 2 * tu * tv * uf + tv * tv * ug)
1800 cv = -(tu * tu * ve + 2 * tu * tv * vf + tv * tv * vg)
1810 gu = (cu * vv - cv * uv) / (uu * vv - uv * uv)
1820 gv = (uu * cv - uv * cu) / (uu * vv - uv * uv)
1830 RETURN

1999 REM
2000 uu = u: vv = v: ku = 80: kv = 40: FOR u = ui TO um STEP (um - ui) / ku
2005 FOR v = vi TO vm STEP (vm - vi) / kv
2006 GOSUB 1200
2007 n = (uy * vz - uz * vy) + (uz * vx - ux * vz) + (ux * vy - uy * vx)
2008 IF n < 0 THEN 2040
2010 GOSUB 1000: GOSUB 1100
2020 PSET (xp, yp)
2040 NEXT v: NEXT u: u = uu: v = vv: RETURN


