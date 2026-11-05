.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
public _sub_410360
.text segment byte public use32 'CODE'
_sub_410360:
mov eax, dword ptr [esp + 4]
add eax, 061A8h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CStreaming11RemoveModelEi
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
