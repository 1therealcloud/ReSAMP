.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
public _RpUVAnimParamKeyFrameInterpolate
public loc_7cc637
public loc_7cc64c
.text segment byte public use32 'CODE'
_RpUVAnimParamKeyFrameInterpolate:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
push esi
mov esi, dword ptr [esp + 8]
fdivp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_7cc637
fadd dword ptr ds:[_twoPi]
jmp short loc_7cc64c
loc_7cc637:
fcom dword ptr ds:[_Pi]
fnstsw ax
and eax, 04100h
jne short loc_7cc64c
fsub dword ptr ds:[_twoPi]
loc_7cc64c:
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [esi + 8]
fld dword ptr [edx + 0Ch]
fsub dword ptr [ecx + 0Ch]
fmul st(0), st(1)
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [esi + 0Ch]
fld dword ptr [edx + 010h]
fsub dword ptr [ecx + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx + 010h]
fstp dword ptr [esi + 010h]
fld dword ptr [edx + 014h]
fsub dword ptr [ecx + 014h]
fmul st(0), st(1)
fadd dword ptr [ecx + 014h]
fstp dword ptr [esi + 014h]
fld dword ptr [edx + 018h]
fsub dword ptr [ecx + 018h]
fmul st(0), st(1)
fadd dword ptr [ecx + 018h]
fstp dword ptr [esi + 018h]
fld dword ptr [edx + 01Ch]
fsub dword ptr [ecx + 01Ch]
fmul st(0), st(1)
fadd dword ptr [ecx + 01Ch]
fstp dword ptr [esi + 01Ch]
pop esi
fstp st(0)
ret
db 090h,090h
.text ends
end
