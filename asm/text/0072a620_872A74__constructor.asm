.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_872A74:byte
public _872A74__constructor
.text segment byte public use32 'CODE'
_872A74__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax], offset _vmt_872A74
mov byte ptr [eax + 07Ch], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
