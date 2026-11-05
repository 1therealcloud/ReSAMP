.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwOsGetMemoryInterface
.text segment byte public use32 'CODE'
_RwOsGetMemoryInterface:
mov eax, dword ptr ds:[_RwEngineInstance]
add eax, 0134h
ret
db 090h,090h,090h,090h,090h
.text ends
end
