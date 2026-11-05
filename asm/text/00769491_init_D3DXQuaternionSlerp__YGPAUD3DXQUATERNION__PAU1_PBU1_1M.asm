.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d751c:byte
public ?init_D3DXQuaternionSlerp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1M@Z
.text segment byte public use32 'CODE'
?init_D3DXQuaternionSlerp@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1M@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
fld dword ptr [esp + 010h]
push ecx
fstp dword ptr [esp]
push dword ptr [esp + 010h]
push dword ptr [esp + 010h]
push dword ptr [esp + 010h]
call dword ptr ds:[unk_8d751c]
ret 010h
.text ends
end
