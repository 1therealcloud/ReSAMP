.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d7534:byte
public _D3DXMatrixAffineTransformation@20
.text segment byte public use32 'CODE'
_D3DXMatrixAffineTransformation@20:
jmp dword ptr ds:[unk_8d7534]
.text ends
end
