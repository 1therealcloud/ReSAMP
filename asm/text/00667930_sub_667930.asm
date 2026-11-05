.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86fd18:byte
public _sub_667930
.text segment byte public use32 'CODE'
_sub_667930:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], offset unk_86fd18
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
