.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??GD3DXQUATERNION@@QBE?AU0@XZ
.text segment byte public use32 'CODE'
??GD3DXQUATERNION@@QBE?AU0@XZ:
fld dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
fchs
fld dword ptr [ecx + 8]
fchs
fld dword ptr [ecx + 4]
fchs
fld dword ptr [ecx]
fchs
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
ret 4
.text ends
end
