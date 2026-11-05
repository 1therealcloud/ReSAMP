.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d7578:byte
public ?init_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z
.text segment byte public use32 'CODE'
?init_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
jmp dword ptr ds:[unk_8d7578]
.text ends
end
