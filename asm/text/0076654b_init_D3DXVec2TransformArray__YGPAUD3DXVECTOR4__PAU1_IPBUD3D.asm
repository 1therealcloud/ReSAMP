.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d757c:byte
public ?init_D3DXVec2TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR2@@IPBUD3DXMATRIX@@I@Z
.text segment byte public use32 'CODE'
?init_D3DXVec2TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR2@@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
push 1
call near ptr _D3DXCpuOptimizations@4
pop ebp
jmp dword ptr ds:[unk_8d757c]
.text ends
end
