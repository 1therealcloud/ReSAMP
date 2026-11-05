.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_411e70
public loc_411eb9
.text segment byte public use32 'CODE'
sub_411e70:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 0Ch]
fadd dword ptr [ecx + 0Ch]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_411eb9
mov eax, 1
ret
loc_411eb9:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
