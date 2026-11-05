.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8aa5b8:byte
public _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId
.text segment byte public use32 'CODE'
_ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset unk_8aa5b8
ret
.text ends
end
