.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
public _RpUVAnimParamKeyFrameBlend
public loc_7cc6c8
public loc_7cc6dd
.text segment byte public use32 'CODE'
_RpUVAnimParamKeyFrameBlend:
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_7cc6c8
fadd dword ptr ds:[_twoPi]
jmp short loc_7cc6dd
loc_7cc6c8:
fcom dword ptr ds:[_Pi]
fnstsw ax
and eax, 04100h
jne short loc_7cc6dd
fsub dword ptr ds:[_twoPi]
loc_7cc6dd:
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 8]
fstp dword ptr [edx + 8]
fld dword ptr [esi + 0Ch]
fsub dword ptr [ecx + 0Ch]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [edx + 0Ch]
fld dword ptr [esi + 010h]
fsub dword ptr [ecx + 010h]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 010h]
fstp dword ptr [edx + 010h]
fld dword ptr [esi + 014h]
fsub dword ptr [ecx + 014h]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 014h]
fstp dword ptr [edx + 014h]
fld dword ptr [esi + 018h]
fsub dword ptr [ecx + 018h]
fmul dword ptr [esp + 014h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [edx + 018h]
fld dword ptr [esi + 01Ch]
fsub dword ptr [ecx + 01Ch]
pop esi
fmul dword ptr [esp + 010h]
fadd dword ptr [ecx + 01Ch]
fstp dword ptr [edx + 01Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
