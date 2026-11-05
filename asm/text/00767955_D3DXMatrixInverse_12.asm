.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74d8:byte
public _D3DXMatrixInverse@12
.text segment byte public use32 'CODE'
_D3DXMatrixInverse@12:
jmp dword ptr ds:[unk_8d74d8]
.text ends
end
