.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c53c:byte
public _sub_700C50
.text segment byte public use32 'CODE'
_sub_700C50:
mov eax, dword ptr ds:[unk_b7c53c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
