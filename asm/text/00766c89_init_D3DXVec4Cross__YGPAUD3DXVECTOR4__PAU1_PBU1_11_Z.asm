.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d74d0:byte
public ?init_D3DXVec4Cross@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11@Z
.text segment byte public use32 'CODE'
?init_D3DXVec4Cross@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
jmp dword ptr ds:[unk_8d74d0]
.text ends
end
