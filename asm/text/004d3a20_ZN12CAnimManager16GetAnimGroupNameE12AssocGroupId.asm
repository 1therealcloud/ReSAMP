.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager24ms_aAnimAssocDefinitionsE:byte
public _ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId
.text segment byte public use32 'CODE'
_ZN12CAnimManager16GetAnimGroupNameE12AssocGroupId:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset _ZN12CAnimManager24ms_aAnimAssocDefinitionsE
ret
.text ends
end
