.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc58:byte
public _RwResourcesGetArenaSize
.text segment byte public use32 'CODE'
_RwResourcesGetArenaSize:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h
.text ends
end
