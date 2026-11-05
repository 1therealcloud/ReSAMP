.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d74ec:byte
public ?init_D3DXQuaternionToAxisAngle@@YGXPBUD3DXQUATERNION@@PAUD3DXVECTOR3@@PAM@Z
.text segment byte public use32 'CODE'
?init_D3DXQuaternionToAxisAngle@@YGXPBUD3DXQUATERNION@@PAUD3DXVECTOR3@@PAM@Z:
push 1
call near ptr _D3DXCpuOptimizations@4
jmp dword ptr ds:[unk_8d74ec]
.text ends
end
