.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXQuaternionConjugate@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z
.text segment byte public use32 'CODE'
?D3DXQuaternionConjugate@@YGPAUD3DXQUATERNION@@PAU1@PBU1@@Z:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
mov eax, dword ptr [esp + 4]
fchs
fstp dword ptr [eax]
fld dword ptr [ecx + 4]
fchs
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fchs
fstp dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
ret 8
.text ends
end
