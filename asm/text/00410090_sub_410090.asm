.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_410090
public loc_4100d5
.text segment byte public use32 'CODE'
sub_410090:
mov eax, dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
xor dl, dl
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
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
mov al, 1
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_4100d5
mov al, dl
loc_4100d5:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
