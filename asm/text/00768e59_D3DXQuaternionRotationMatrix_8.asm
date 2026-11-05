.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d74f0:byte
public _D3DXQuaternionRotationMatrix@8
.text segment byte public use32 'CODE'
_D3DXQuaternionRotationMatrix@8:
jmp dword ptr ds:[unk_8d74f0]
.text ends
end
