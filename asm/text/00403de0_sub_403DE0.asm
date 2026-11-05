.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2b68:byte
public _sub_403DE0
.text segment byte public use32 'CODE'
_sub_403DE0:
mov eax, dword ptr ds:[unk_8e2b68]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
