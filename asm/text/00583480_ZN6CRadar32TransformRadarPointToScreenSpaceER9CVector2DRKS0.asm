.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858a10:byte
extern unk_858b8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_866b70:byte
extern unk_866b74:byte
extern unk_866b78:byte
extern unk_ba67a1:byte
extern unk_ba67ac:byte
extern unk_ba67b0:byte
extern unk_ba67b4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
public loc_5834b4
.text segment byte public use32 'CODE'
_ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:
mov al, byte ptr ds:[unk_ba67a1]
mov ecx, dword ptr [esp + 4]
test al, al
mov eax, dword ptr [esp + 8]
je short loc_5834b4
fld dword ptr ds:[unk_ba67ac]
fmul dword ptr [eax]
fadd dword ptr ds:[unk_ba67b0]
fstp dword ptr [ecx]
fld dword ptr ds:[unk_ba67ac]
fmul dword ptr [eax + 4]
fsubr dword ptr ds:[unk_ba67b4]
fstp dword ptr [ecx + 4]
ret
loc_5834b4:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_866b78]
fmul st(0), st(1)
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr ds:[unk_858a10]
faddp st(2), st(0)
fmul dword ptr [eax]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fstp dword ptr [ecx]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fld dword ptr ds:[unk_866b74]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_866b70]
fsubr st(0), st(2)
fld st(1)
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fstp dword ptr [ecx + 4]
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
