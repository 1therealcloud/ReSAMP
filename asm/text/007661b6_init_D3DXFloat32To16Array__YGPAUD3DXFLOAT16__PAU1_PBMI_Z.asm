.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d7574:byte
public ?init_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z
.text segment byte public use32 'CODE'
?init_D3DXFloat32To16Array@@YGPAUD3DXFLOAT16@@PAU1@PBMI@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
jmp dword ptr ds:[unk_8d7574]
.text ends
end
