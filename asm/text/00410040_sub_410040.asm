.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_410040
public loc_410084
.text segment byte public use32 'CODE'
sub_410040:
mov eax, dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 0Ch]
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
jne short loc_410084
mov eax, 1
ret 4
loc_410084:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
