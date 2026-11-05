.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74dc:byte
public _D3DXQuaternionMultiply@12
.text segment byte public use32 'CODE'
_D3DXQuaternionMultiply@12:
jmp dword ptr ds:[unk_8d74dc]
.text ends
end
