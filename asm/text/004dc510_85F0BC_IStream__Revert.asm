.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85F0BC_IStream__Revert
.text segment byte public use32 'CODE'
_85F0BC_IStream__Revert:
mov eax, 080004001h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
