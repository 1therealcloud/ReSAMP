.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d75a8:byte
public ?init_D3DXPSGPTessellateNPatch@@YGXPAUD3DXVECTOR3@@PAUD3DXVECTOR2@@KPAM222K@Z
.text segment byte public use32 'CODE'
?init_D3DXPSGPTessellateNPatch@@YGXPAUD3DXVECTOR3@@PAUD3DXVECTOR2@@KPAM222K@Z:
push ebp
mov ebp, esp
push 1
call near ptr _D3DXCpuOptimizations@4
pop ebp
jmp dword ptr ds:[unk_8d75a8]
.text ends
end
