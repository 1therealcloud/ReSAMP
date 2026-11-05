.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85F0BC_IStream__UnlockRegion
.text segment byte public use32 'CODE'
_85F0BC_IStream__UnlockRegion:
mov eax, 080004001h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
