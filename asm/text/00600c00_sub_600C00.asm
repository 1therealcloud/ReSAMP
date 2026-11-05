.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_600C00
public loc_600c0e
public loc_600c11
public loc_600c58
.text segment byte public use32 'CODE'
_sub_600C00:
mov eax, dword ptr [ecx]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_600c0e
lea eax, [edx + 030h]
jmp short loc_600c11
loc_600c0e:
add eax, 4
loc_600c11:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fsub dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 0BCh]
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
jne short loc_600c58
mov eax, 1
ret 4
loc_600c58:
xor eax, eax
ret 4
db 090h,090h,090h
.text ends
end
