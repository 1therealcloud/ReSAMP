.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d7544:byte
public _D3DXQuaternionSquadSetup@28
.text segment byte public use32 'CODE'
_D3DXQuaternionSquadSetup@28:
jmp dword ptr ds:[unk_8d7544]
.text ends
end
