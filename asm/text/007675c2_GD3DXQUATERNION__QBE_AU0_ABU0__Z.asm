.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??GD3DXQUATERNION@@QBE?AU0@ABU0@@Z
.text segment byte public use32 'CODE'
??GD3DXQUATERNION@@QBE?AU0@ABU0@@Z:
fld dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 8]
fsub dword ptr [eax + 0Ch]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
ret 8
.text ends
end
