.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d75a4:byte
public ?init_D3DXPSGPUpdateSkinnedMesh@@YGXPBUD3DXMATRIX@@0PAE1KKPAPAE2KKPAMH@Z
.text segment byte public use32 'CODE'
?init_D3DXPSGPUpdateSkinnedMesh@@YGXPBUD3DXMATRIX@@0PAE1KKPAPAE2KKPAMH@Z:
push ebp
mov ebp, esp
push 1
call near ptr _D3DXCpuOptimizations@4
pop ebp
jmp dword ptr ds:[unk_8d75a4]
.text ends
end
