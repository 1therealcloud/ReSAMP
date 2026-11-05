.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6c4130
.text segment byte public use32 'CODE'
sub_6c4130:
fld dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
fsin
xor ecx, ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], 03F800000h
fst dword ptr [eax]
fld dword ptr [esp + 4]
fcos
fld st(0)
fchs
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 010h]
fstp dword ptr [eax + 014h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
