.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4A9FC0
public loc_4aa004
.text segment byte public use32 'CODE'
_sub_4A9FC0:
mov eax, dword ptr [esp + 4]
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
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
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
jne short loc_4aa004
mov al, 1
ret 4
loc_4aa004:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
