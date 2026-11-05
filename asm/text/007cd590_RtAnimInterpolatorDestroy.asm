.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RtAnimInterpolatorDestroy
.text segment byte public use32 'CODE'
_RtAnimInterpolatorDestroy:
mov ecx, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [ecx + 0138h]
db 090h,090h,090h,090h
.text ends
end
