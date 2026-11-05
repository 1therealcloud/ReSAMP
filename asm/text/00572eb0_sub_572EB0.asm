.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c16ebc:byte
public _sub_572EB0
.text segment byte public use32 'CODE'
_sub_572EB0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + unk_c16ebc]
ret
db 090h,090h,090h,090h
.text ends
end
