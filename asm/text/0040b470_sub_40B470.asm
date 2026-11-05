.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
public _sub_40B470
.text segment byte public use32 'CODE'
_sub_40B470:
mov eax, dword ptr [esp + 4]
add eax, 0122h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CStreaming19SetModelIsDeletableEi
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
