.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1cdc8:byte
public _sub_645680
.text segment byte public use32 'CODE'
_sub_645680:
mov eax, dword ptr [esp + 4]
imul eax, eax, 094h
mov eax, dword ptr [eax + unk_c1cdc8]
shr eax, 1
not eax
and eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
