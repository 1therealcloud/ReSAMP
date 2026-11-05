.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d7534:byte
public ?init_D3DXMatrixAffineTransformation@@YGPAUD3DXMATRIX@@PAU1@MPBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1@Z
.text segment byte public use32 'CODE'
?init_D3DXMatrixAffineTransformation@@YGPAUD3DXMATRIX@@PAU1@MPBUD3DXVECTOR3@@PBUD3DXQUATERNION@@1@Z:
push ebp
mov ebp, esp
push 1
call near ptr _D3DXCpuOptimizations@4
fld dword ptr [ebp + 0Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 8]
call dword ptr ds:[unk_8d7534]
pop ebp
ret 014h
.text ends
end
