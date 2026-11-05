.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b5d4b2:byte
public _ifpFileGetUsageCount
.text segment byte public use32 'CODE'
_ifpFileGetUsageCount:
mov eax, dword ptr [esp + 4]
shl eax, 5
movsx eax, word ptr [eax + unk_b5d4b2]
ret
db 090h
.text ends
end
