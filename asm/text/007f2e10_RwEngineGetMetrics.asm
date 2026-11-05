.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwEngineGetMetrics
.text segment byte public use32 'CODE'
_RwEngineGetMetrics:
mov eax, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + 014Ch]
ret
db 090h,090h,090h,090h
.text ends
end
