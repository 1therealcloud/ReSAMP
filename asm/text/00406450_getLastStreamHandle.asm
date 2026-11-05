.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4898:byte
public _getLastStreamHandle
.text segment byte public use32 'CODE'
_getLastStreamHandle:
mov eax, dword ptr ds:[unk_8e4898]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
