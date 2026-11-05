.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
public _releaseExternalScript
.text segment byte public use32 'CODE'
_releaseExternalScript:
mov eax, dword ptr [esp + 4]
add eax, 06676h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CStreaming11RemoveModelEi
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
