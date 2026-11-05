.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4E7F00
.text segment byte public use32 'CODE'
_sub_4E7F00:
mov eax, ecx
mov dword ptr [eax + 064h], 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
