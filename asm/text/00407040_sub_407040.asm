.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b71b60:byte
public _sub_407040
.text segment byte public use32 'CODE'
_sub_407040:
mov eax, dword ptr ds:[unk_b71b60]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
