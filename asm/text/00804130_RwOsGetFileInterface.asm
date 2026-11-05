.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwOsGetFileInterface
.text segment byte public use32 'CODE'
_RwOsGetFileInterface:
mov eax, dword ptr ds:[_RwEngineInstance]
add eax, 0C4h
ret
db 090h,090h,090h,090h,090h
.text ends
end
