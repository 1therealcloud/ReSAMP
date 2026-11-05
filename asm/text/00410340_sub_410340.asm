.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
public _sub_410340
.text segment byte public use32 'CODE'
_sub_410340:
mov ecx, dword ptr [esp + 4]
add ecx, 061A8h
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN10CStreaming12RequestModelEii
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
