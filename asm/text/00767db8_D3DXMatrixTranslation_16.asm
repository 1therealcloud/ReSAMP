.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74f8:byte
public _D3DXMatrixTranslation@16
.text segment byte public use32 'CODE'
_D3DXMatrixTranslation@16:
jmp dword ptr ds:[unk_8d74f8]
.text ends
end
