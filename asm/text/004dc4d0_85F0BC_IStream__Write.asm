.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85F0BC_IStream__Write
.text segment byte public use32 'CODE'
_85F0BC_IStream__Write:
mov eax, 080004001h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
