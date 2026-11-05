.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43E020
.text segment byte public use32 'CODE'
_sub_43E020:
fld dword ptr [esp + 4]
mov eax, ecx
fsub dword ptr [esp + 0Ch]
fstp dword ptr [eax]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [eax + 0Ch]
fld dword ptr [esp + 4]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [eax + 8]
fld dword ptr [esp + 8]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [eax + 4]
ret 0Ch
.text ends
end
