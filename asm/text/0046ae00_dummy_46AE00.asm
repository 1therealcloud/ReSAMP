.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_46AE00
.text segment byte public use32 'CODE'
dummy_46AE00:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [ecx + 030h]
fadd dword ptr [eax]
fstp dword ptr [ecx + 030h]
fadd dword ptr [ecx + 034h]
fstp dword ptr [ecx + 034h]
fadd dword ptr [ecx + 038h]
fstp dword ptr [ecx + 038h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
