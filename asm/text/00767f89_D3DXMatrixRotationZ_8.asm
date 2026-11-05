.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d7510:byte
public _D3DXMatrixRotationZ@8
.text segment byte public use32 'CODE'
_D3DXMatrixRotationZ@8:
jmp dword ptr ds:[unk_8d7510]
.text ends
end
