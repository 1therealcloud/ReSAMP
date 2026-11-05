.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d7494:byte
public ?init_D3DXVec3Transform@@YGPAUD3DXVECTOR4@@PAU1@PBUD3DXVECTOR3@@PBUD3DXMATRIX@@@Z
.text segment byte public use32 'CODE'
?init_D3DXVec3Transform@@YGPAUD3DXVECTOR4@@PAU1@PBUD3DXVECTOR3@@PBUD3DXMATRIX@@@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
jmp dword ptr ds:[unk_8d7494]
.text ends
end
