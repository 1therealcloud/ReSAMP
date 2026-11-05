.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_4d1610
public loc_4d1650
.text segment byte public use32 'CODE'
sub_4d1610:
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4d1650
fstp st(0)
mov dword ptr [ecx + 0Ch], 03F800000h
ret
loc_4d1650:
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld st(0)
fmul dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
