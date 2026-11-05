.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix10SetRotateZEf
.text segment byte public use32 'CODE'
_ZN7CMatrix10SetRotateZEf:
fld dword ptr [esp + 4]
xor eax, eax
fcos
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 024h], eax
mov dword ptr [ecx + 028h], 03F800000h
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], eax
fld dword ptr [esp + 4]
fsin
fld st(1)
fstp dword ptr [ecx]
fst dword ptr [ecx + 4]
fchs
fstp dword ptr [ecx + 010h]
fstp dword ptr [ecx + 014h]
ret 4
db 090h,090h,090h,090h
.text ends
end
