.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e0e48:byte
public sub_7e77a0
.text segment byte public use32 'CODE'
sub_7e77a0:
mov eax, dword ptr [esp + 4]
mov edx, offset unk_8e0e48
lea ecx, [eax*4]
sub edx, ecx
mov eax, dword ptr [edx]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
