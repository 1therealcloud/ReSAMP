.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d74f4:byte
public ?init_D3DXQuaternionRotationYawPitchRoll@@YGPAUD3DXQUATERNION@@PAU1@MMM@Z
.text segment byte public use32 'CODE'
?init_D3DXQuaternionRotationYawPitchRoll@@YGPAUD3DXQUATERNION@@PAU1@MMM@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
fld dword ptr [esp + 010h]
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fstp dword ptr [esp]
push dword ptr [esp + 010h]
call dword ptr ds:[unk_8d74f4]
ret 010h
.text ends
end
