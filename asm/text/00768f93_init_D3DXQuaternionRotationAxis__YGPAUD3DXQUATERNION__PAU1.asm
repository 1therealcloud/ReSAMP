.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d7504:byte
public ?init_D3DXQuaternionRotationAxis@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXVECTOR3@@M@Z
.text segment byte public use32 'CODE'
?init_D3DXQuaternionRotationAxis@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXVECTOR3@@M@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
fld dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
call dword ptr ds:[unk_8d7504]
ret 0Ch
.text ends
end
