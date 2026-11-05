.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??HD3DXQUATERNION@@QBE?AU0@ABU0@@Z
.text segment byte public use32 'CODE'
??HD3DXQUATERNION@@QBE?AU0@ABU0@@Z:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 0Ch]
fadd dword ptr [ecx + 0Ch]
fld dword ptr [eax + 8]
fadd dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fadd dword ptr [ecx + 4]
fld dword ptr [eax]
mov eax, dword ptr [esp + 4]
fadd dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
ret 8
.text ends
end
