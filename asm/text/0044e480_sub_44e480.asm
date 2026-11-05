.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_44e480
public loc_44e4a9
.text segment byte public use32 'CODE'
sub_44e480:
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_44e4a9
fstp st(0)
mov dword ptr [ecx], 03F800000h
ret
loc_44e4a9:
fsqrt
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
ret
db 090h,090h
.text ends
end
