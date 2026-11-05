.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXVec3Subtract@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1@Z
.text segment byte public use32 'CODE'
?D3DXVec3Subtract@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1@Z:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 0Ch]
fsub dword ptr [edx]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fstp dword ptr [eax + 8]
ret 0Ch
.text ends
end
