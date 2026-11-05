.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrixpLERKS_
.text segment byte public use32 'CODE'
_ZN7CMatrixpLERKS_:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 010h]
fadd dword ptr [eax + 010h]
fstp dword ptr [eax + 010h]
fld dword ptr [ecx + 020h]
fadd dword ptr [eax + 020h]
fstp dword ptr [eax + 020h]
fld dword ptr [ecx + 4]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 014h]
fadd dword ptr [eax + 014h]
fstp dword ptr [eax + 014h]
fld dword ptr [ecx + 024h]
fadd dword ptr [eax + 024h]
fstp dword ptr [eax + 024h]
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fld dword ptr [ecx + 018h]
fadd dword ptr [eax + 018h]
fstp dword ptr [eax + 018h]
fld dword ptr [ecx + 028h]
fadd dword ptr [eax + 028h]
fstp dword ptr [eax + 028h]
fld dword ptr [ecx + 030h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
fld dword ptr [ecx + 034h]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [ecx + 038h]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
