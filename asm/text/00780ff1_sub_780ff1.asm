.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_780ff1
.text segment byte public use32 'CODE'
sub_780ff1:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 4]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
ret 4
.text ends
end
